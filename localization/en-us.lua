return {
    descriptions = {
        Joker = {
            j_fcat_revelation = {name = 'Revelation Joker', text = {
                'Reveal {C:attention}1{} more upcoming', 'card above the deck'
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
                'return {C:attention}1{} played card to your hand'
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
            k_fcat_negative = 'Negative!',
            k_fcat_face_down = 'Face-down card',
            k_fcat_spirit_title = 'Spirit Cat',
            k_fcat_spirit_hint = 'Choose up to 2 cards to draw first next Blind, in selection order.',
            k_fcat_retrieval_title = 'Retrieval',
            k_fcat_retrieval_hint = 'Choose 1 card to return to your hand, or confirm to skip.',
            k_fcat_confirm = 'Confirm'
        },
        v_dictionary = {fcat_card_name = '#1# of #2#'}
    }
}
