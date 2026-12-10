local mod = ...

local function count_active_jokers(key)
    local count = 0
    for _, joker in ipairs(G.jokers and G.jokers.cards or {}) do
        if joker.config.center.key == key and not joker.debuff and not joker.getting_sliced then
            count = count + 1
        end
    end
    return count
end

local function has_omniscient_deck()
    local back = G.GAME.selected_back
    return back and back.effect and back.effect.center and back.effect.center.key == 'b_fcat_omniscient'
end

local function card_name(card)
    local center = card.config.center
    if SMODS.has_no_rank(card) then
        return localize{type = 'name_text', set = center.set, key = center.key}
    end
    local rank = localize(card.base.value, 'ranks')
    if SMODS.has_no_suit(card) then return rank end
    local suit = localize(card.base.suit, 'suits_plural')
    return localize{type = 'variable', key = 'fcat_card_name', vars = {rank, suit}}
end

local function label(config)
    config.colour = config.colour or G.C.UI.TEXT_LIGHT
    config.scale = config.scale or 0.35
    return {n = G.UIT.T, config = config}
end

local preview_box, preview_deck
local function update_preview(game)
    local text = ''
    if game.STAGE == game.STAGES.RUN and game.STATE == game.STATES.SELECTING_HAND and game.deck then
        local count = count_active_jokers('j_fcat_revelation')
        local used = game.GAME.used_vouchers or {}
        if used.v_fcat_prophecy then count = count + 2 end
        if used.v_fcat_prophet then count = count + 2 end
        if has_omniscient_deck() then count = count + 1 end

        local cards = game.deck.cards
        local names = {}
        for offset = 0, math.min(count, #cards) - 1 do
            names[#names + 1] = card_name(cards[#cards - offset])
        end
        if #names > 0 then
            text = localize('k_fcat_next') .. '  ' .. table.concat(names, ' / ')
        end
    end

    if preview_box and (text == '' or preview_deck ~= game.deck) then
        preview_box:remove()
        preview_box, preview_deck = nil, nil
    end
    if text == '' then return end
    mod.preview_text = text
    if not preview_box then
        preview_deck = game.deck
        preview_box = UIBox{
            definition = {n = G.UIT.ROOT, config = {
                align = 'cm', colour = G.C.L_BLACK, r = 0.12, padding = 0.10, maxw = 7.4,
            }, nodes = {label{ref_table = mod, ref_value = 'preview_text', scale = 0.32, maxw = 7.1}}},
            config = {align = 'tl', major = game.deck, offset = {x = 1.72, y = -0.12}, bond = 'Weak'}
        }
    end
end

local game_update = Game.update
function Game:update(dt)
    game_update(self, dt)
    update_preview(self)
end

local page_size = 8
local function button(caption, action, config)
    config.align = 'cm'
    config.button = action
    config.hover = true
    config.colour = config.colour or G.C.BLUE
    config.padding = 0.09
    config.r = 0.1
    config.focus_args = {nav = 'wide'}
    return {n = G.UIT.C, config = config, nodes = {label(caption)}}
end

local function picker_page(selection)
    local rows = {}
    local first = (selection.page - 1) * page_size + 1
    for index = first, math.min(first + page_size - 1, #selection.cards) do
        local item = selection.cards[index]
        local offset = index - first
        if offset % 4 == 0 then
            rows[#rows + 1] = {n = G.UIT.R, config = {align = 'cm', padding = 0.06}, nodes = {}}
        end
        local row = rows[#rows].nodes
        row[#row + 1] = button({ref_table = item, ref_value = 'caption', maxw = 2.5},
            'fcat_choose_card', {fcat_item = item, func = 'fcat_card_colour', minw = 2.65, minh = 0.72})
    end
    if #selection.cards > page_size then
        rows[#rows + 1] = {n = G.UIT.R, config = {align = 'cm', padding = 0.08}, nodes = {
            button({text = '<'}, 'fcat_previous_page', {minw = 0.8}),
            label{text = selection.page .. ' / ' .. math.ceil(#selection.cards / page_size)},
            button({text = '>'}, 'fcat_next_page', {minw = 0.8})
        }}
    end
    return {n = G.UIT.ROOT, config = {align = 'cm', colour = G.C.CLEAR}, nodes = rows}
end

local function change_page(delta)
    local pending = mod.selection
    if not pending or not G.OVERLAY_MENU then return end
    local page = math.max(1, math.min(math.ceil(#pending.cards / page_size), pending.page + delta))
    if page == pending.page then return end
    pending.page = page
    local holder = G.OVERLAY_MENU:get_UIE_by_ID('fcat_picker_page')
    holder.config.object:remove()
    holder.config.object = UIBox{definition = picker_page(pending), config = {parent = holder}}
    holder.UIBox:recalculate()
end

G.FUNCS.fcat_previous_page = function() change_page(-1) end
G.FUNCS.fcat_next_page = function() change_page(1) end

G.FUNCS.fcat_card_colour = function(e)
    e.config.colour = e.config.fcat_item.order and G.C.GREEN or G.C.BLUE
end

G.FUNCS.fcat_choose_card = function(e)
    local pending = mod.selection
    if not pending then return end
    local item = e.config.fcat_item
    if item.order then
        table.remove(pending.chosen, item.order)
        item.order, item.caption = nil, item.name
    elseif pending.limit == 1 then
        if pending.chosen[1] then
            local previous = pending.chosen[1]
            previous.order, previous.caption = nil, previous.name
        end
        pending.chosen[1] = item
    elseif #pending.chosen < pending.limit then
        pending.chosen[#pending.chosen + 1] = item
    end
    for order, chosen in ipairs(pending.chosen) do
        chosen.order = order
        chosen.caption = order .. '. ' .. chosen.name
    end
end

G.FUNCS.fcat_confirm_selection = function()
    local pending = mod.selection
    if not pending or pending.run ~= G.GAME then return end
    if pending.limit == 1 then
        local chosen = pending.chosen[1]
        if chosen then chosen.card.fcat_return_to_hand = true end
        G.GAME.fcat_retrieval_hand = G.GAME.hands_played
    else
        local ids = {}
        for _, item in ipairs(pending.chosen) do ids[#ids + 1] = item.id end
        G.GAME.fcat_deck_selection = ids
        G.GAME.current_round.fcat_selection_done = true
    end
    mod.selection = nil
    G.FUNCS.exit_overlay_menu()
end

local function open_picker(area, limit, title, hint)
    if G.OVERLAY_MENU then return true end

    local selection = {run = G.GAME, cards = {}, chosen = {}, page = 1, limit = limit}
    for index, card in ipairs(area.cards) do
        if card.playing_card and not (card.destroyed or card.shattered or card.getting_sliced) then
            local name = card.facing == 'back' and localize('k_fcat_face_down') or card_name(card)
            name = '(' .. index .. ') ' .. name
            selection.cards[#selection.cards + 1] = {card = card, id = card.playing_card, name = name, caption = name}
        end
    end
    if #selection.cards == 0 then return false end
    mod.selection = selection
    G.SETTINGS.paused = true
    G.FUNCS.overlay_menu{
        config = {no_esc = true},
        definition = create_UIBox_generic_options{
            back_label = localize('k_fcat_confirm'), back_func = 'fcat_confirm_selection',
            contents = {
                {n = G.UIT.R, config = {align = 'cm', padding = 0.12}, nodes = {
                    label{text = localize(title), scale = 0.58}
                }},
                {n = G.UIT.R, config = {align = 'cm', padding = 0.08}, nodes = {
                    label{text = localize(hint)}
                }},
                {n = G.UIT.R, config = {align = 'cm'}, nodes = {
                    {n = G.UIT.O, config = {id = 'fcat_picker_page',
                        object = UIBox{definition = picker_page(selection), config = {align = 'cm'}}}}
                }}
            }
        }
    }
    return true
end

function mod.wait_for_selection()
    local game = G.GAME
    if not game.blind or game.chips < game.blind.chips or game.current_round.fcat_selection_done
        or #G.hand.cards == 0 or count_active_jokers('j_fcat_spirit_cat') == 0 then
        return false
    end
    return open_picker(G.hand, 2, 'k_fcat_spirit_title', 'k_fcat_spirit_hint')
end

function mod.wait_for_retrieval()
    if G.GAME.fcat_retrieval_hand == G.GAME.hands_played or #G.play.cards == 0 then return false end
    if not has_omniscient_deck() and count_active_jokers('j_fcat_retrieval') == 0 then return false end
    return open_picker(G.play, 1, 'k_fcat_retrieval_title', 'k_fcat_retrieval_hint')
end

function mod.apply_selection()
    G.GAME.current_round.fcat_selection_done = nil
    local ids = G.GAME.fcat_deck_selection
    G.GAME.fcat_deck_selection = nil
    if not ids then return end
    local cards = G.deck.cards
    -- The draw routine takes the last entry first. Earlier selections go on last.
    for order = #ids, 1, -1 do
        for index = #cards, 1, -1 do
            if cards[index].playing_card == ids[order] then
                local reserved = table.remove(cards, index)
                cards[#cards + 1] = reserved
                break
            end
        end
    end
end
