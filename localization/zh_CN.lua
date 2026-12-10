return {
    descriptions = {
        Joker = {
            j_fcat_revelation = {name = '启示小丑', text = {'在牌堆上方额外显示', '接下来要抽的{C:attention}1{}张牌'}},
            j_fcat_black_cat = {name = '不祥黑猫', text = {
                '每张计分且未触发效果的{C:attention}幸运牌{}',
                '使此小丑永久获得{C:chips}+#1#{}筹码',
                '{C:inactive}（当前为{C:chips}+#2#{C:inactive}筹码）'
            }},
            j_fcat_stargazer = {name = '追星者', text = {
                '摧毁所有打出的{C:diamonds}方片{}',
                '每摧毁一张，永久获得{C:chips}+#1#{}筹码',
                '{C:inactive}（当前为{C:chips}+#2#{C:inactive}筹码）'
            }},
            j_fcat_nine_lives = {name = '九命灵猫', text = {'复制每张打出并计分的{C:attention}9{}', '并将复制品加入牌堆'}},
            j_fcat_leopard_cat = {name = '豹猫', text = {
                '选择盲注时，生成一张{C:tarot}隐者{}', '{C:inactive}（必须有空余消耗牌栏位）'
            }},
            j_fcat_kitten = {name = '幼猫', text = {'每击败一个{C:attention}Boss 盲注{}', '使一张随机小丑牌变为{C:dark_edition}负片{}'}},
            j_fcat_spirit_cat = {name = '通灵猫', text = {'击败盲注后，从剩余手牌中', '选择至多{C:attention}2{}张牌，在下个盲注优先抽到'}},
            j_fcat_hunt = {name = '捕猎', text = {'击败盲注后，将最后一手', '打出的{C:attention}牌型{}升{C:attention}1{}级'}},
            j_fcat_retrieval = {name = '折返', text = {'每次出牌结算后，可以将', '{C:attention}1{}张打出的牌拿回手中'}}
        },
        Voucher = {
            v_fcat_prophecy = {name = '预言', text = {'在牌堆上方额外显示', '接下来要抽的{C:attention}2{}张牌'}},
            v_fcat_prophet = {name = '先知', text = {'在牌堆上方额外显示', '接下来要抽的{C:attention}2{}张牌'}}
        },
        Back = {
            b_fcat_omniscient = {name = '通晓牌组', text = {
                '预见接下来要抽的{C:attention}1{}张牌',
                '每次出牌结算后，可以将',
                '{C:attention}1{}张打出的牌拿回手中'
            }}
        }
    },
    misc = {
        dictionary = {
            k_fcat_next = '接下来',
            k_fcat_negative = '负片！',
            k_fcat_face_down = '背面朝上的牌',
            k_fcat_spirit_title = '通灵猫',
            k_fcat_spirit_hint = '可选零至两张牌，下个盲注按选择顺序优先抽取。',
            k_fcat_retrieval_title = '折返',
            k_fcat_retrieval_hint = '选一张打出的牌拿回手中，也可以空选后确认。',
            k_fcat_confirm = '确认'
        },
        v_dictionary = {fcat_card_name = '#2##1#'}
    }
}
