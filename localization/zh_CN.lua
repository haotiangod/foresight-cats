return {
    descriptions = {
        Joker = {
            j_fcat_revelation = {name = '启示小丑', text = {'在牌堆上方额外显示', '接下来要抽的{C:attention}2{}张牌'}},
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
            j_fcat_retrieval = {name = '折返', text = {'每次出牌结算后，可以将', '最多{C:attention}2{}张打出的牌拿回手中'}},
            j_fcat_seeker = {name = '闻道者', text = {
                '额外预见接下来要抽的{C:attention}5{}张牌',
                '每个盲注的初始{C:red}弃牌次数-1{}'
            }},
            j_fcat_eternity = {name = '永恒', text = {
                '用第一手牌击败{C:attention}盲注{}时',
                '可选择一张仍在场上的出牌',
                '将其版本改为{C:dark_edition}负片{}'
            }},
            j_fcat_rebirth = {name = '轮回', text = {
                '本局每累计摧毁{C:attention}5{}张扑克牌',
                '每个盲注额外获得{C:blue}+1{}次出手',
                '{C:inactive}（本局累计 #1# 张，当前 +#2# 次）'
            }},
            j_fcat_red_joker = {name = '红色小丑', text = {
                '每使用一次{C:attention}弃牌{}，此小丑',
                '永久获得{C:mult}+#1#{}倍率',
                '{C:inactive}（当前为{C:mult}+#2#{C:inactive}倍率）'
            }},
            j_fcat_curious_cat = {name = '好奇猫猫', text = {
                '本局每打出一种不同的{C:attention}牌型{}',
                '此小丑的乘算倍率增加{C:attention}#1#{}',
                '{C:inactive}（当前为{X:mult,C:white}X#2#{C:inactive}倍率）'
            }},
            j_fcat_pollinator = {name = '招蜂惹蝶', text = {
                '若计分牌中有一张{C:clubs}梅花{}',
                '和另一张{C:diamonds}方片{}，此小丑永久',
                '获得{C:mult}+#1#{}倍率',
                '{C:inactive}（当前为{C:mult}+#2#{C:inactive}倍率）'
            }}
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
            k_fcat_forecast_order = '预见顺序',
            k_fcat_forecast_hint = '从左到右、从上到下依次抽取。悬停查看牌面效果。',
            k_fcat_negative = '负片！',
            k_fcat_face_down = '背面朝上的牌',
            k_fcat_spirit_title = '通灵猫',
            k_fcat_spirit_hint = '可选零至两张牌，下个盲注按选择顺序优先抽取。',
            k_fcat_retrieval_title = '折返',
            k_fcat_retrieval_hint = '可选至多两张打出的牌拿回手中，也可以空选后确认。',
            k_fcat_retrieval_deck_hint = '可选一张打出的牌拿回手中，也可以空选后确认。',
            k_fcat_eternity_title = '永恒',
            k_fcat_eternity_hint = '可以选择一张打出的牌改为负片，也可以空选后确认。',
            k_fcat_confirm = '确认'
        },
        v_dictionary = {fcat_card_name = '#2##1#'}
    }
}
