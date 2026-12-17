return {
    descriptions = {
        Enhanced = {
            m_ao_venom = {
                name = "Токсична карта",
                text = {
                    "Посилюється від {C:green}Епідемії{} ({C:attention}#1#%{}, {C:purple}#2#{})",
                    "{C:inactive}0-24%:{} {C:chips}+25{} фішок | {C:inactive}25-54%:{} {C:chips}+40{}, {C:mult}+4{}",
                    "{C:inactive}55-79%:{} {C:chips}+50{}, {C:mult}+8{} | {C:inactive}80%+:{} {C:chips}+50{}, {X:mult,C:white}X1.35{}",
                    "Шанс заразити сусідню карту праворуч"
                }
            }
        },
        Joker = {
            j_ao_silver_age = {
                name = "Клоун Срібного віку",
                text = {
                    "Перша залікова карта кожного ходу",
                    "стає {C:green}Токсичною{}",
                    "Кожна {C:green}Токсична{} карта дає випадковий",
                    "фокус: {C:chips}+#1#{}, {C:mult}+#2#{} або {C:money}+$#3#{}"
                }
            },
            j_ao_mobster = {
                name = "Гангстер Аззарелло",
                text = {
                    "Кожна {C:green}Токсична{} карта дає {C:mult}+#1#{} множ.",
                    "В кінці раунду {C:money}+$1{} за кожні {C:attention}12%{} Епідемії",
                    "{C:inactive}(Макс. $6; $0 у Невиліковному божевіллі){}",
                    "{C:inactive}(Зараз {C:money}+$#2#{C:inactive} | Епідемія #3#%){}"
                }
            },
            j_ao_tourist = {
                name = "«Турист»",
                text = {
                    "Отримує {C:mult}+2{} множ. щоразу, коли",
                    "карта заражається {C:green}Токсином{}",
                    "{C:inactive}({C:mult}+4{} множ. в Анархії та вище){}",
                    "{C:inactive}(Зараз {C:mult}+#1#{C:inactive} множ.){}"
                }
            },
            j_ao_pale_man = {
                name = "«Блідий чоловік»",
                text = {
                    "Поширення {C:green}Токсину{} на сусідню",
                    "карту праворуч гарантоване ({C:attention}100%{})",
                    "Кожна залікова {C:green}Токсична{} карта",
                    "дає {C:chips}+#1#{} фішок"
                }
            },
            j_ao_serious_house = {
                name = "Лікарня Аркхем",
                text = {
                    "Скинуті {C:green}Токсичні{} карти {C:blue}очищуються{}",
                    "Дає {C:mult}+#2#{} множ. і {C:money}+$#3#{} за кожну очищену",
                    "Бонус {C:money}+$#4#{}, якщо очищення опустило нижче {C:purple}80%{}",
                    "{C:inactive}(Зараз {C:mult}+#1#{C:inactive} множ.){}"
                }
            },
            j_ao_digital_parasite = {
                name = "Цифровий паразит",
                text = {
                    "Якщо в руці є {C:green}Токсичні{} і чисті карти:",
                    "Перекидає {C:green}Токсин{} із {C:attention}найменшої{} Токсичної",
                    "на {C:attention}найбільшу{} чисту ({C:chips}+#2#{} назавжди)",
                    "та дає {X:mult,C:white}X#1#{} множ."
                }
            },
            j_ao_batman_laughs = {
                name = "Бетмен, який сміється",
                text = {
                    "Дає {X:mult,C:white}X0.15{} множ. за кожні {C:attention}5%{} Епідемії",
                    "В {C:red}Анархії{} та вище повторно активує",
                    "першу залікову {C:green}Токсичну{} карту",
                    "{C:inactive}(Зараз {X:mult,C:white}X#1#{C:inactive} множ. | #2#%){}"
                }
            },
            j_ao_emperor = {
                name = "Імператор Джокер",
                text = {
                    "{C:purple}Всемогутній (55%+):{} Вимикає дебафи фаз 3-4.",
                    "Кожну руку поглинає {C:green}Токсин{} із {C:attention}2{} карт ({X:mult,C:white}+X#2#{})",
                    "{C:red}Слабкий (0-54%):{} Втрачає {X:mult,C:white}-X#2#{} множ. за руку",
                    "{C:inactive}(Зараз {X:mult,C:white}X#1#{C:inactive} множ. | Статус: #3#){}"
                }
            }
        },
        Tarot = {
            c_ao_smilex = {
                name = "Колба Smilex",
                text = {
                    "Заражає {C:green}Токсином{} до {C:attention}#1#{}",
                    "обраних карт у руці"
                }
            },
            c_ao_antidote = {
                name = "Антидот Вейна",
                text = {
                    "{C:blue}Очищує{} до {C:attention}#1#{} обраних",
                    "{C:green}Токсичних{} карт і приносить",
                    "{C:money}+$#2#{} за кожну очищену карту"
                }
            }
        },
        Back = {
            b_ao_arkham = {
                name = "Колода Аркхема",
                text = {
                    "Старт із {C:attention}10{} {C:green}Токсичними{} картами,",
                    "{C:tarot}Колбою Smilex{} та",
                    "{C:tarot}Антидотом Вейна{}"
                }
            }
        },
        Blind = {
            bl_ao_infected_batman = {
                name = "Заражений Бетмен",
                text = {
                    "Непарні руки: Бетмен очищує зіграний Токсин",
                    "Парні руки: Кров Джокера заражає руку",
                    "і піднімає Епідемію на +1 фазу"
                }
            }
        }
    },
    misc = {
        challenge_names = {
            c_ao_arkham_demo = "Епідемія Аркхема (Демо)"
        },
        v_text = {
            ch_c_ao_demo_rule = {
                "Старт із {C:attention}16 Токсичними картами{} та {C:green}4 DC-Джокерами{} для швидкого тесту"
            }
        },
        dictionary = {
            ao_phase_1 = "Інкубація",
            ao_phase_2 = "Психоз",
            ao_phase_3 = "Анархія",
            ao_phase_4 = "Невиліковне божевілля",
            ao_status_powerful = "Всемогутній",
            ao_status_weak = "Слабкий",
            ao_hud_title = "Епідемія",
            ao_hud_shield = "ЗАХИСТ",
            ao_msg_overload = "ПЕРЕВАНТАЖЕННЯ!",
            ao_msg_venom = "Токсин!",
            ao_msg_clean_hand = "Чиста рука!",
            ao_msg_purged = "Очищено!",
            ao_msg_joker_blood = "Кров Джокера!",
            ao_msg_acid_flower = "Кислотна квітка!",
            ao_msg_cured = "Вилікувано!",
            ao_msg_stabilized = "Стабілізовано!",
            ao_msg_host_jump = "Зміна носія!",
            ao_msg_again = "Знову!",
            ao_msg_feast = "Всемогутність!",
            ao_msg_weak = "Слабкість!"
        }
    }
}
