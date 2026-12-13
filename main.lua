local mod = SMODS.current_mod
local load = assert(SMODS.load_file('deck.lua'))
load(mod)

SMODS.Atlas{key = 'jokers', path = 'jokers.png', px = 71, py = 95}
SMODS.Atlas{key = 'vouchers', path = 'vouchers.png', px = 71, py = 95}
SMODS.Atlas{key = 'back', path = 'back.png', px = 71, py = 95}

SMODS.Voucher{key = 'prophecy', atlas = 'vouchers', pos = {x = 0, y = 0}, cost = 10}
SMODS.Voucher{
    key = 'prophet', atlas = 'vouchers', pos = {x = 1, y = 0}, cost = 10,
    requires = {'v_fcat_prophecy'}
}
SMODS.Back{key = 'omniscient', atlas = 'back', pos = {x = 0, y = 0}}

SMODS.Joker{
    key = 'revelation', atlas = 'jokers', pos = {x = 0, y = 0},
    rarity = 1, cost = 4, blueprint_compat = false
}

local function chip_vars(self, info_queue, card)
    local extra = card.ability.extra
    return {vars = {extra.gain, extra.chips}}
end

local black_cat_gain = 25

SMODS.Joker{
    key = 'black_cat', atlas = 'jokers', pos = {x = 1, y = 0},
    rarity = 2, cost = 6, blueprint_compat = true,
    config = {extra = {chips = 0}},
    loc_vars = function(self, info_queue, card)
        return {vars = {black_cat_gain, card.ability.extra.chips}}
    end,
    calculate = function(self, card, context)
        local extra = card.ability.extra
        if card.debuff then return end
        if not context.blueprint and not context.retrigger_joker then
            if context.before then
                -- One result per physical card, even when Lucky is retriggered.
                card.fcat_lucky = {}
            elseif context.individual and context.cardarea == G.play and card.fcat_lucky then
                local played = context.other_card
                if not played.debuff and SMODS.has_enhancement(played, 'm_lucky') then
                    card.fcat_lucky[played] = card.fcat_lucky[played] or not not played.lucky_trigger
                end
            elseif context.after and card.fcat_lucky then
                local gain = 0
                for _, triggered in pairs(card.fcat_lucky) do
                    if not triggered then gain = gain + black_cat_gain end
                end
                card.fcat_lucky = nil
                if gain > 0 then
                    extra.chips = extra.chips + gain
                    return {message = localize('k_upgrade_ex'), colour = G.C.CHIPS}
                end
            end
        end
        if context.joker_main and extra.chips > 0 then return {chips = extra.chips} end
    end
}

local function is_diamond(card)
    return card.base.suit == 'Diamonds' and not SMODS.has_no_suit(card)
end

SMODS.Joker{
    key = 'stargazer', atlas = 'jokers', pos = {x = 2, y = 0},
    rarity = 3, cost = 8, blueprint_compat = true,
    config = {extra = {gain = 15, chips = 0}},
    loc_vars = chip_vars,
    calculate = function(self, card, context)
        local extra = card.ability.extra
        if card.debuff then return end
        if not context.blueprint and not context.retrigger_joker then
            local target = context.destroy_card
            if target and target.area == G.play and is_diamond(target) then
                return {remove = true}
            elseif context.remove_playing_cards and context.scoring_hand then
                local gain = 0
                for _, removed in ipairs(context.removed) do
                    if removed.area == G.play and is_diamond(removed) then
                        gain = gain + extra.gain
                    end
                end
                if gain > 0 then
                    extra.chips = extra.chips + gain
                    return {message = localize('k_upgrade_ex'), colour = G.C.CHIPS}
                end
            end
        end
        if context.joker_main and extra.chips > 0 then return {chips = extra.chips} end
    end
}

SMODS.Joker{
    key = 'nine_lives', atlas = 'jokers', pos = {x = 3, y = 0},
    rarity = 3, cost = 8, blueprint_compat = false,
    calculate = function(self, card, context)
        if context.after and not card.debuff and not context.blueprint and not context.retrigger_joker then
            local copies = {}
            for _, played in ipairs(context.scoring_hand) do
                if not played.debuff and played:get_id() == 9 then
                    G.playing_card = (G.playing_card or 0) + 1
                    local copy = SMODS.copy_card(played, {playing_card = G.playing_card, area = G.deck})
                    copy:start_materialize()
                    copies[#copies + 1] = copy
                end
            end
            if #copies > 0 then
                SMODS.calculate_context({playing_card_added = true, cards = copies})
                return {message = localize('k_copied_ex')}
            end
        end
    end
}

SMODS.Joker{
    key = 'leopard_cat', atlas = 'jokers', pos = {x = 4, y = 0},
    rarity = 3, cost = 8, blueprint_compat = true,
    loc_vars = function(self, info_queue)
        info_queue[#info_queue + 1] = G.P_CENTERS.c_hermit
    end,
    calculate = function(self, card, context)
        if context.setting_blind and not card.debuff and not card.getting_sliced
            and #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
            G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
            G.E_MANAGER:add_event(Event({func = function()
                G.GAME.consumeable_buffer = math.max(0, G.GAME.consumeable_buffer - 1)
                if #G.consumeables.cards < G.consumeables.config.card_limit then
                    SMODS.add_card{key = 'c_hermit'}
                end
                return true
            end}))
        end
    end
}

SMODS.Joker{
    key = 'kitten', atlas = 'jokers', pos = {x = 5, y = 0},
    rarity = 4, cost = 20, blueprint_compat = false,
    loc_vars = function(self, info_queue)
        info_queue[#info_queue + 1] = G.P_CENTERS.e_negative
    end,
    calculate = function(self, card, context)
        if not (context.end_of_round and context.main_eval and context.beat_boss
            and not context.game_over and not card.debuff and not context.blueprint
            and not context.retrigger_joker) then return end

        local eligible = {}
        for _, joker in ipairs(G.jokers.cards) do
            if not joker.getting_sliced and not (joker.edition and joker.edition.negative) then
                eligible[#eligible + 1] = joker
            end
        end
        if #eligible > 0 then
            local target = pseudorandom_element(eligible, pseudoseed('fcat_kitten'))
            target:set_edition('e_negative', true)
            return {message = localize('k_fcat_negative'), colour = G.C.DARK_EDITION}
        end
    end
}

SMODS.Joker{
    key = 'spirit_cat', atlas = 'jokers', pos = {x = 6, y = 0},
    rarity = 3, cost = 8, blueprint_compat = false
}

SMODS.Joker{
    key = 'hunt', atlas = 'jokers', pos = {x = 7, y = 0},
    rarity = 3, cost = 8, blueprint_compat = false,
    calculate = function(self, card, context)
        if context.end_of_round and context.main_eval and context.game_over == false
            and not card.debuff and not context.blueprint and not context.retrigger_joker then
            local hand = G.GAME.last_hand_played
            if hand and G.GAME.hands[hand] then
                return {level_up = 1, level_up_hand = hand}
            end
        end
    end
}

SMODS.Joker{
    key = 'retrieval', atlas = 'jokers', pos = {x = 8, y = 0},
    rarity = 2, cost = 6, blueprint_compat = false
}

SMODS.Joker{
    key = 'seeker', atlas = 'jokers', pos = {x = 9, y = 0},
    rarity = 2, cost = 6, blueprint_compat = false,
    add_to_deck = function()
        G.GAME.round_resets.discards = G.GAME.round_resets.discards - 1
    end,
    remove_from_deck = function()
        G.GAME.round_resets.discards = G.GAME.round_resets.discards + 1
    end
}

SMODS.Joker{
    key = 'eternity', atlas = 'jokers', pos = {x = 10, y = 0},
    rarity = 3, cost = 8, blueprint_compat = false,
    loc_vars = function(self, info_queue)
        info_queue[#info_queue + 1] = G.P_CENTERS.e_negative
    end
}

SMODS.Joker{
    key = 'rebirth', atlas = 'jokers', pos = {x = 11, y = 0},
    rarity = 3, cost = 8, blueprint_compat = false,
    loc_vars = function()
        local total = mod.destroyed_total()
        return {vars = {total, math.floor(total / 5)}}
    end,
    calculate = function(self, card, context)
        if not (context.setting_blind and not card.debuff and not card.getting_sliced
            and not context.blueprint and not context.retrigger_joker) then return end
        local extra = math.floor(mod.destroyed_total() / 5)
        if extra > 0 then ease_hands_played(extra, true) end
    end
}

SMODS.Joker{
    key = 'red_joker', atlas = 'jokers', pos = {x = 12, y = 0},
    rarity = 1, cost = 6, blueprint_compat = true,
    config = {extra = {gain = 1, mult = 0}},
    loc_vars = function(self, info_queue, card)
        local extra = card.ability.extra
        return {vars = {extra.gain, extra.mult}}
    end,
    calculate = function(self, card, context)
        if card.debuff then return end
        local extra = card.ability.extra
        if context.pre_discard and not context.hook and not context.blueprint and not context.retrigger_joker then
            extra.mult = extra.mult + extra.gain
            return {message = localize('k_upgrade_ex'), colour = G.C.MULT}
        end
        if context.joker_main and extra.mult > 0 then return {mult = extra.mult} end
    end
}

local function curious_cat_xmult(card)
    local types = 0
    for _, hand in pairs(G.GAME and G.GAME.hands or {}) do
        if (hand.played or 0) > 0 then types = types + 1 end
    end
    return 1 + types * card.ability.extra.gain
end

SMODS.Joker{
    key = 'curious_cat', atlas = 'jokers', pos = {x = 13, y = 0},
    rarity = 3, cost = 8, blueprint_compat = true,
    config = {extra = {gain = 0.25}},
    loc_vars = function(self, info_queue, card)
        return {vars = {card.ability.extra.gain, curious_cat_xmult(card)}}
    end,
    calculate = function(self, card, context)
        if context.joker_main and not card.debuff then
            local xmult = curious_cat_xmult(card)
            if xmult > 1 then return {xmult = xmult} end
        end
    end
}

local function has_scoring_club_and_diamond(scoring_hand)
    local club_seen, diamond_seen = false, false
    for _, scored in ipairs(scoring_hand) do
        local club, diamond = scored:is_suit('Clubs'), scored:is_suit('Diamonds')
        if (club and diamond_seen) or (diamond and club_seen) then return true end
        club_seen = club_seen or club
        diamond_seen = diamond_seen or diamond
    end
    return false
end

local pollinator_gain = 2
SMODS.Joker{
    key = 'pollinator', atlas = 'jokers', pos = {x = 14, y = 0},
    rarity = 2, cost = 6, blueprint_compat = true,
    config = {extra = {mult_bonus = 0}},
    loc_vars = function(self, info_queue, card)
        return {vars = {pollinator_gain, card.ability.extra.mult_bonus or 0}}
    end,
    calculate = function(self, card, context)
        if card.debuff then return end
        local extra = card.ability.extra
        -- Version 0.5.5 stored the per-hand gain in extra.mult.
        local bonus = extra.mult_bonus or 0
        if context.before and not context.blueprint and not context.retrigger_joker
            and has_scoring_club_and_diamond(context.scoring_hand) then
            extra.mult_bonus = bonus + pollinator_gain
            return {message = localize('k_upgrade_ex'), colour = G.C.MULT}
        end
        if context.joker_main and bonus > 0 then return {mult = bonus} end
    end
}
