return {
    descriptions = {
        Joker = {
            j_fcat_revelation = {name = 'Revelation Joker', text = {
                'Reveal {C:attention}2{} more upcoming', 'cards above the deck'
            }},
            j_fcat_black_cat = {name = 'Ominous Black Cat', text = {
                'Gains {C:chips}+#1#{} Chips for each scored',
                '{C:attention}Lucky Card{} with no lucky trigger',
                '{C:inactive}(Currently {C:chips}+#2#{C:inactive} Chips)'
            }},
            j_fcat_stargazer = {name = 'Stargazer', text = {
                'Destroy every played {C:diamonds}Diamond{}',
                'and gain {C:chips}+#1#{} Chips for each',
                '{C:inactive}(Currently {C:chips}+#2#{C:inactive} Chips)'
            }},
            j_fcat_nine_lives = {name = 'Nine-Lived Cat', text = {
                'Add a copy of each scored {C:attention}9{}', 'directly to your deck'
            }},
            j_fcat_leopard_cat = {name = 'Leopard Cat', text = {
                'Create {C:tarot}The Hermit{} when', 'a Blind is selected',
                '{C:inactive}(Must have room)'
            }},
            j_fcat_kitten = {name = 'Kitten', text = {
                'After defeating a {C:attention}Boss Blind{},',
                'make a random Joker {C:dark_edition}Negative{}'
            }},
            j_fcat_spirit_cat = {name = 'Spirit Cat', text = {
                'After defeating a Blind, choose up',
                'to {C:attention}2{} cards remaining in hand',
                'to draw first next Blind'
            }},
            j_fcat_hunt = {name = 'Hunt', text = {
                'After defeating a Blind, upgrade',
                'the last {C:attention}poker hand{} played'
            }},
            j_fcat_retrieval = {name = 'Retrieval', text = {
                'After each played hand, you may',
                'return up to {C:attention}2{} played cards to your hand'
            }},
            j_fcat_seeker = {name = 'Seeker', text = {
                'Reveal {C:attention}5{} more upcoming cards',
                '{C:red}-1{} starting discard each Blind'
            }},
            j_fcat_eternity = {name = 'Eternity', text = {
                'Win a {C:attention}Blind{} on your first hand',
                'to make up to {C:attention}1{} surviving played',
                'card {C:dark_edition}Negative{}'
            }},
            j_fcat_rebirth = {name = 'Rebirth', text = {
                '{C:blue}+1{} hand each Blind for every {C:attention}5{}',
                'playing cards destroyed this run',
                '{C:inactive}(#1# destroyed, currently +#2# hands)'
            }},
            j_fcat_red_joker = {name = 'Red Joker', text = {
                'This Joker gains {C:mult}+#1#{} Mult',
                'every time you use a {C:attention}discard{}',
                '{C:inactive}(Currently {C:mult}+#2#{C:inactive} Mult)'
            }},
            j_fcat_curious_cat = {name = 'Curious Cat', text = {
                'Gains {C:attention}#1#{} X Mult for each',
                'distinct {C:attention}poker hand{} played this run',
                '{C:inactive}(Currently {X:mult,C:white}X#2#{C:inactive} Mult)'
            }},
            j_fcat_pollinator = {name = 'Pollinator', text = {
                'This Joker permanently gains {C:mult}+#1#{} Mult',
                'if scoring cards include a {C:clubs}Club{}',
                'and a separate {C:diamonds}Diamond{}',
                '{C:inactive}(Currently {C:mult}+#2#{C:inactive} Mult)'
            }}
        },
        Voucher = {
            v_fcat_prophecy = {name = 'Prophecy', text = {'Reveal {C:attention}2{} more upcoming', 'cards above the deck'}},
            v_fcat_prophet = {name = 'Prophet', text = {'Reveal {C:attention}2{} more upcoming', 'cards above the deck'}}
        },
        Back = {
            b_fcat_omniscient = {name = 'Omniscient Deck', text = {
                'Reveal the next {C:attention}1{} card',
                'After each played hand, you may',
                'return {C:attention}1{} played card to your hand'
            }}
        }
    },
    misc = {
        dictionary = {
            k_fcat_next = 'Next',
            k_fcat_forecast_order = 'Foresight',
            k_fcat_forecast_hint = 'Draw order: left to right, top to bottom. Hover a card for details.',
            k_fcat_negative = 'Negative!',
            k_fcat_face_down = 'Face-down card',
            k_fcat_spirit_title = 'Spirit Cat',
            k_fcat_spirit_hint = 'Choose up to 2 cards to draw first next Blind, in selection order.',
            k_fcat_retrieval_title = 'Retrieval',
            k_fcat_retrieval_hint = 'Return up to 2 played cards to your hand, or confirm to skip.',
            k_fcat_retrieval_deck_hint = 'Return 1 played card to your hand, or confirm to skip.',
            k_fcat_eternity_title = 'Eternity',
            k_fcat_eternity_hint = 'Choose 1 played card to make Negative, or confirm to skip.',
            k_fcat_confirm = 'Confirm'
        },
        v_dictionary = {fcat_card_name = '#1# of #2#'}
    }
}
