return {
    descriptions = {
        Enhanced = {
            m_ao_venom = {
                name = "Токсичная карта",
                text = {
                    "Усиливается от {C:green}Эпидемии{} ({C:attention}#1#%{}, {C:purple}#2#{})",
                    "{C:inactive}0-24%:{} {C:chips}+25{} фишек | {C:inactive}25-54%:{} {C:chips}+40{}, {C:mult}+4{}",
                    "{C:inactive}55-79%:{} {C:chips}+50{}, {C:mult}+8{} | {C:inactive}80%+:{} {C:chips}+50{}, {X:mult,C:white}X1.35{}",
                    "Шанс заразить соседнюю карту справа"
                }
            }
        },
        Joker = {
            j_ao_silver_age = {
                name = "Клоун Серебряного века",
                text = {
                    "Первая сыгравшая карта каждого хода",
                    "становится {C:green}Токсичной{}",
                    "Каждая {C:green}Токсичная{} карта даёт случайный",
                    "фокус: {C:chips}+#1#{}, {C:mult}+#2#{} или {C:money}+$#3#{}"
                }
            },
            j_ao_mobster = {
                name = "Гангстер Аззарелло",
                text = {
                    "Каждая {C:green}Токсичная{} карта даёт {C:mult}+#1#{} множ.",
                    "В конце раунда {C:money}+$1{} за каждые {C:attention}12%{} Эпидемии",
                    "{C:inactive}(Макс. $6; $0 в Неизлечимом безумии){}",
                    "{C:inactive}(Сейчас {C:money}+$#2#{C:inactive} | Эпидемия #3#%){}"
                }
            },
            j_ao_tourist = {
                name = "«Турист»",
                text = {
                    "Получает {C:mult}+2{} множ. каждый раз, когда",
                    "карта заражается {C:green}Токсином{}",
                    "{C:inactive}({C:mult}+4{} множ. в Анархии и выше){}",
                    "{C:inactive}(Сейчас {C:mult}+#1#{C:inactive} множ.){}"
                }
            },
            j_ao_pale_man = {
                name = "«Бледный человек»",
                text = {
                    "Распространение {C:green}Токсина{} на соседа",
                    "справа гарантировано ({C:attention}100%{})",
                    "Каждая сыгравшая {C:green}Токсичная{} карта",
                    "даёт {C:chips}+#1#{} фишек"
                }
            },
            j_ao_serious_house = {
                name = "Лечебница Аркхем",
                text = {
                    "Сброшенные {C:green}Токсичные{} карты {C:blue}очищаются{}",
                    "Даёт {C:mult}+#2#{} множ. и {C:money}+$#3#{} за каждую очищенную",
                    "Бонус {C:money}+$#4#{}, если очистка снизила ниже {C:purple}80%{}",
                    "{C:inactive}(Сейчас {C:mult}+#1#{C:inactive} множ.){}"
                }
            },
            j_ao_digital_parasite = {
                name = "Цифровой паразит",
                text = {
                    "Если в руке есть {C:green}Токсичные{} и чистые карты:",
                    "Переносит {C:green}Токсин{} с {C:attention}младшей{} Токсичной",
                    "на {C:attention}старшую{} чистую ({C:chips}+#2#{} навсегда)",
                    "и даёт {X:mult,C:white}X#1#{} множ."
                }
            },
            j_ao_batman_laughs = {
                name = "Бэтмен, который смеётся",
                text = {
                    "Даёт {X:mult,C:white}X0.15{} множ. за каждые {C:attention}5%{} Эпидемии",
                    "В {C:red}Анархии{} и выше повторно активирует",
                    "первую сыгравшую {C:green}Токсичную{} карту",
                    "{C:inactive}(Сейчас {X:mult,C:white}X#1#{C:inactive} множ. | #2#%){}"
                }
            },
            j_ao_emperor = {
                name = "Император Джокер",
                text = {
                    "{C:purple}Всемогущий (55%+):{} Отключает дебаффы фаз 3-4.",
                    "Каждую руку поглощает {C:green}Токсин{} с {C:attention}2{} карт ({X:mult,C:white}+X#2#{})",
                    "{C:red}Слабый (0-54%):{} Теряет {X:mult,C:white}-X#2#{} множ. за руку",
                    "{C:inactive}(Сейчас {X:mult,C:white}X#1#{C:inactive} множ. | Статус: #3#){}"
                }
            }
        },
        Tarot = {
            c_ao_smilex = {
                name = "Колба Smilex",
                text = {
                    "Заражает {C:green}Токсином{} до {C:attention}#1#{}",
                    "выбранных карт в руке"
                }
            },
            c_ao_antidote = {
                name = "Антидот Уэйна",
                text = {
                    "{C:blue}Очищает{} до {C:attention}#1#{} выбранных",
                    "{C:green}Токсичных{} карт и приносит",
                    "{C:money}+$#2#{} за каждую очищенную карту"
                }
            }
        },
        Back = {
            b_ao_arkham = {
                name = "Колода Аркхема",
                text = {
                    "Старт с {C:attention}10{} {C:green}Токсичными{} картами,",
                    "{C:tarot}Колбой Smilex{} и",
                    "{C:tarot}Антидотом Уэйна{}"
                }
            }
        },
        Blind = {
            bl_ao_infected_batman = {
                name = "Заражённый Бэтмен",
                text = {
                    "Нечётные руки: Бэтмен очищает сыгранный Токсин",
                    "Чётные руки: Кровь Джокера заражает руку",
                    "и повышает Эпидемию на +1 фазу"
                }
            }
        }
    },
    misc = {
        challenge_names = {
            c_ao_arkham_demo = "Эпидемия Аркхема (Демо)"
        },
        v_text = {
            ch_c_ao_demo_rule = {
                "Старт с {C:attention}16 Токсичными картами{} и {C:green}4 DC-Джокерами{} для быстрого теста"
            }
        },
        dictionary = {
            ao_phase_1 = "Инкубация",
            ao_phase_2 = "Психоз",
            ao_phase_3 = "Анархия",
            ao_phase_4 = "Неизлечимое безумие",
            ao_status_powerful = "Всемогущий",
            ao_status_weak = "Слабый",
            ao_hud_title = "Эпидемия",
            ao_hud_shield = "ЗАЩИТА",
            ao_msg_overload = "ПЕРЕГРУЗКА!",
            ao_msg_venom = "Токсин!",
            ao_msg_clean_hand = "Чистая рука!",
            ao_msg_purged = "Очищено!",
            ao_msg_joker_blood = "Кровь Джокера!",
            ao_msg_acid_flower = "Кислотный цветок!",
            ao_msg_cured = "Исцелено!",
            ao_msg_stabilized = "Стабилизация!",
            ao_msg_host_jump = "Смена носителя!",
            ao_msg_again = "Снова!",
            ao_msg_feast = "Всемогущество!",
            ao_msg_weak = "Слабость!"
        }
    }
}
