return {
    descriptions = {
        Enhanced = {
            m_ao_venom = {
                name = "Venom Card",
                text = {
                    "Scales with {C:green}Epidemic{} ({C:attention}#1#%{}, {C:purple}#2#{})",
                    "{C:inactive}0-24%:{} {C:chips}+25{} Chips | {C:inactive}25-54%:{} {C:chips}+40{}, {C:mult}+4{}",
                    "{C:inactive}55-79%:{} {C:chips}+50{}, {C:mult}+8{} | {C:inactive}80%+:{} {C:chips}+50{}, {X:mult,C:white}X1.35{}",
                    "Chance to spread to card on the right"
                }
            }
        },
        Joker = {
            j_ao_silver_age = {
                name = "Silver Age Clown",
                text = {
                    "First scored card each hand",
                    "becomes a {C:green}Venom{} card",
                    "Each scored {C:green}Venom{} card triggers",
                    "a random gag: {C:chips}+#1#{}, {C:mult}+#2#{}, or {C:money}+$#3#{}"
                }
            },
            j_ao_mobster = {
                name = "Azzarello's Mobster",
                text = {
                    "Each scored {C:green}Venom{} card gives {C:mult}+#1#{} Mult",
                    "Earn {C:money}+$1{} per {C:attention}12%{} Epidemic at end of round",
                    "{C:inactive}(Max $6; $0 in Incurable Madness){}",
                    "{C:inactive}(Currently {C:money}+$#2#{C:inactive} | Epidemic #3#%){}"
                }
            },
            j_ao_tourist = {
                name = "The Tourist",
                text = {
                    "Gains {C:mult}+2{} Mult whenever a card",
                    "is infected with {C:green}Venom{}",
                    "{C:inactive}({C:mult}+4{} Mult in Anarchy or higher){}",
                    "{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult){}"
                }
            },
            j_ao_pale_man = {
                name = "The Pale Man",
                text = {
                    "{C:green}Venom{} spread to the right",
                    "neighbor is guaranteed ({C:attention}100%{})",
                    "Each scored {C:green}Venom{} card",
                    "gives {C:chips}+#1#{} Chips"
                }
            },
            j_ao_serious_house = {
                name = "Serious House",
                text = {
                    "Discarded {C:green}Venom{} cards are {C:blue}cured{}",
                    "Gains {C:mult}+#2#{} Mult and {C:money}+$#3#{} per cured card",
                    "Earn {C:money}+$#4#{} if curing drops below {C:purple}80%{}",
                    "{C:inactive}(Currently {C:mult}+#1#{C:inactive} Mult){}"
                }
            },
            j_ao_digital_parasite = {
                name = "Digital Parasite",
                text = {
                    "If played hand has both {C:green}Venom{} & healthy cards:",
                    "Moves {C:green}Venom{} from {C:attention}lowest{} Venom card",
                    "to {C:attention}highest{} healthy card ({C:chips}+#2#{} perm Chips)",
                    "and gives {X:mult,C:white}X#1#{} Mult"
                }
            },
            j_ao_batman_laughs = {
                name = "The Batman Who Laughs",
                text = {
                    "Gives {X:mult,C:white}X0.15{} Mult per {C:attention}5%{} Epidemic",
                    "In {C:red}Anarchy{} or higher, retrigger",
                    "the first scored {C:green}Venom{} card",
                    "{C:inactive}(Currently {X:mult,C:white}X#1#{C:inactive} Mult | #2#%){}"
                }
            },
            j_ao_emperor = {
                name = "Emperor Joker",
                text = {
                    "{C:purple}Omnipotent (55%+):{} Disables Phase 3-4 debuffs.",
                    "Every hand absorbs {C:green}Venom{} from {C:attention}2{} deck cards ({X:mult,C:white}+X#2#{})",
                    "{C:red}Weak (0-54%):{} Loses {X:mult,C:white}-X#2#{} Mult per played hand",
                    "{C:inactive}(Currently {X:mult,C:white}X#1#{C:inactive} Mult | Status: #3#){}"
                }
            }
        },
        Tarot = {
            c_ao_smilex = {
                name = "Smilex Flask",
                text = {
                    "Infects up to {C:attention}#1#{} selected",
                    "cards with {C:green}Venom{}"
                }
            },
            c_ao_antidote = {
                name = "Wayne's Antidote",
                text = {
                    "{C:blue}Cures{} up to {C:attention}#1#{} selected",
                    "{C:green}Venom{} cards and earns",
                    "{C:money}+$#2#{} per cured card"
                }
            }
        },
        Back = {
            b_ao_arkham = {
                name = "Arkham Deck",
                text = {
                    "Start run with {C:attention}10{} {C:green}Venom{} cards,",
                    "a {C:tarot}Smilex Flask{}, and",
                    "{C:tarot}Wayne's Antidote{}"
                }
            }
        },
        Blind = {
            bl_ao_infected_batman = {
                name = "Infected Batman",
                text = {
                    "Odd hands: Batman purges played Venom",
                    "Even hands: Joker Blood infects hand",
                    "and spikes Epidemic +1 Phase"
                }
            }
        }
    },
    misc = {
        challenge_names = {
            c_ao_arkham_demo = "Arkham Outbreak (Demo)"
        },
        v_text = {
            ch_c_ao_demo_rule = {
                "Starts with {C:attention}16 Venom cards{} and {C:green}4 DC Jokers{} for rapid testing"
            }
        },
        dictionary = {
            ao_phase_1 = "Incubation",
            ao_phase_2 = "Psychosis",
            ao_phase_3 = "Anarchy",
            ao_phase_4 = "Incurable Madness",
            ao_status_powerful = "Omnipotent",
            ao_status_weak = "Weak",
            ao_hud_title = "Epidemic",
            ao_hud_shield = "IMMUNE",
            ao_msg_overload = "OVERLOAD!",
            ao_msg_venom = "Venom!",
            ao_msg_clean_hand = "Clean Hand!",
            ao_msg_purged = "Purged!",
            ao_msg_joker_blood = "Joker Blood!",
            ao_msg_acid_flower = "Acid Flower!",
            ao_msg_cured = "Cured!",
            ao_msg_stabilized = "Stabilized!",
            ao_msg_host_jump = "Host Jump!",
            ao_msg_again = "Again!",
            ao_msg_feast = "Omnipotent!",
            ao_msg_weak = "Weak!"
        }
    }
}
