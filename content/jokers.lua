--- 8 DC Comics Jokers for Arkham Outbreak (fully localized via localization/*.lua)

-- #3 Silver Age Clown (1950s) - Common
SMODS.Joker {
    key = 'silver_age',
    atlas = 'jokers',
    pos = { x = 0, y = 0 },
    rarity = 1,
    cost = 4,
    blueprint_compat = true,
    config = { extra = { chips = 30, mult = 8, dollars = 2 } },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_ao_venom
        return { vars = { card.ability.extra.chips, card.ability.extra.mult, card.ability.extra.dollars } }
    end,
    calculate = function(self, card, context)
        if context.before and context.scoring_hand and context.scoring_hand[1] and not context.blueprint then
            local first = context.scoring_hand[1]
            if not AO.is_venom(first) then
                AO.infect_card(first, 'silver_age')
                return {
                    message = AO.loc('ao_msg_acid_flower', 'Acid Flower!'),
                    colour = G.C.GREEN,
                    card = first
                }
            end
        end
        if context.individual and context.cardarea == G.play and AO.is_venom(context.other_card) then
            local roll = pseudorandom('ao_silver_gag', 1, 3)
            if roll == 1 then
                return { chips = card.ability.extra.chips, card = card }
            elseif roll == 2 then
                return { mult = card.ability.extra.mult, card = card }
            else
                return { dollars = card.ability.extra.dollars, card = card }
            end
        end
    end
}

-- #8 Azzarello's Mobster (2008) - Common
SMODS.Joker {
    key = 'mobster',
    atlas = 'jokers',
    pos = { x = 1, y = 0 },
    rarity = 1,
    cost = 5,
    blueprint_compat = true,
    config = { extra = { mult = 6, max_dollars = 6 } },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_ao_venom
        local eff_phase, stats = AO.get_effective_phase()
        local payout = 0
        if eff_phase < 4 then
            payout = math.min(card.ability.extra.max_dollars, math.floor(stats.percent / 12))
        end
        return { vars = { card.ability.extra.mult, payout, stats.percent } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and AO.is_venom(context.other_card) then
            return {
                mult = card.ability.extra.mult,
                card = card
            }
        end
    end,
    calc_dollar_bonus = function(self, card)
        local eff_phase, stats = AO.get_effective_phase()
        if eff_phase >= 4 then return nil end
        local payout = math.min(card.ability.extra.max_dollars, math.floor(stats.percent / 12))
        if payout > 0 then
            return payout
        end
    end
}

-- #4 The Tourist (The Killing Joke, 1988) - Uncommon
SMODS.Joker {
    key = 'tourist',
    atlas = 'jokers',
    pos = { x = 2, y = 0 },
    rarity = 2,
    cost = 6,
    blueprint_compat = true,
    config = { extra = { mult = 0 } },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_ao_venom
        return { vars = { card.ability.extra.mult } }
    end,
    calculate = function(self, card, context)
        if context.joker_main and card.ability.extra.mult > 0 then
            return {
                mult = card.ability.extra.mult
            }
        end
    end
}

-- #7 The Pale Man (Endgame, 2014) - Uncommon
SMODS.Joker {
    key = 'pale_man',
    atlas = 'jokers',
    pos = { x = 3, y = 0 },
    rarity = 2,
    cost = 6,
    blueprint_compat = true,
    config = { extra = { chips = 35 } },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_ao_venom
        return { vars = { card.ability.extra.chips } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and AO.is_venom(context.other_card) then
            return {
                chips = card.ability.extra.chips,
                card = card
            }
        end
    end
}

-- #5 Serious House (Arkham Asylum, 1989) - Uncommon
SMODS.Joker {
    key = 'serious_house',
    atlas = 'jokers',
    pos = { x = 4, y = 0 },
    rarity = 2,
    cost = 6,
    blueprint_compat = true,
    config = { extra = { mult = 0, gain = 3, cash = 1, cooldown_bonus = 5 } },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_ao_venom
        return { vars = { card.ability.extra.mult, card.ability.extra.gain, card.ability.extra.cash, card.ability.extra.cooldown_bonus } }
    end,
    calculate = function(self, card, context)
        if context.discard and context.other_card and AO.is_venom(context.other_card) and not context.blueprint then
            local before_stats = AO.get_epidemic_stats()
            if AO.cure_card(context.other_card) then
                local after_stats = AO.get_epidemic_stats()
                card.ability.extra.mult = card.ability.extra.mult + card.ability.extra.gain
                local earned = card.ability.extra.cash
                local msg = AO.loc('ao_msg_cured', 'Cured!') .. ' +' .. tostring(card.ability.extra.gain)
                if before_stats.phase == 4 and after_stats.phase < 4 then
                    earned = earned + card.ability.extra.cooldown_bonus
                    msg = AO.loc('ao_msg_stabilized', 'Stabilized!') .. ' +$' .. tostring(earned)
                end
                ease_dollars(earned)
                return {
                    message = msg,
                    colour = G.C.BLUE,
                    card = card
                }
            end
        end
        if context.joker_main and card.ability.extra.mult > 0 then
            return {
                mult = card.ability.extra.mult
            }
        end
    end
}

-- #15 Digital Parasite (Batman Beyond) - Uncommon
SMODS.Joker {
    key = 'digital_parasite',
    atlas = 'jokers',
    pos = { x = 5, y = 0 },
    rarity = 2,
    cost = 7,
    blueprint_compat = true,
    config = { extra = { xmult = 1.75, bonus_chips = 20, triggered_this_hand = false } },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_ao_venom
        return { vars = { card.ability.extra.xmult, card.ability.extra.bonus_chips } }
    end,
    calculate = function(self, card, context)
        if context.before and context.full_hand and not context.blueprint then
            card.ability.extra.triggered_this_hand = false
            local lowest_venom = nil
            local highest_healthy = nil
            for _, c in ipairs(context.full_hand) do
                local rank_id = c:get_id() or 0
                if AO.is_venom(c) then
                    if (not lowest_venom) or (rank_id < (lowest_venom:get_id() or 99)) then
                        lowest_venom = c
                    end
                else
                    if (not highest_healthy) or (rank_id > (highest_healthy:get_id() or -1)) then
                        highest_healthy = c
                    end
                end
            end

            if lowest_venom and highest_healthy then
                AO.cure_card(lowest_venom)
                AO.infect_card(highest_healthy, 'digital_parasite')
                highest_healthy.ability.perma_bonus = (highest_healthy.ability.perma_bonus or 0) + card.ability.extra.bonus_chips
                card.ability.extra.triggered_this_hand = true
                return {
                    message = AO.loc('ao_msg_host_jump', 'Host Jump!'),
                    colour = G.C.GREEN,
                    card = highest_healthy
                }
            end
        end

        if context.joker_main and card.ability.extra.triggered_this_hand then
            return {
                x_mult = card.ability.extra.xmult
            }
        end

        if context.after and not context.blueprint then
            card.ability.extra.triggered_this_hand = false
        end
    end
}

-- #14 The Batman Who Laughs (Dark Nights: Metal, 2017) - Rare
SMODS.Joker {
    key = 'batman_laughs',
    atlas = 'jokers',
    pos = { x = 6, y = 0 },
    rarity = 3,
    cost = 8,
    blueprint_compat = true,
    config = { extra = { per_five = 0.15 } },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_ao_venom
        local _, stats = AO.get_effective_phase()
        local xmult = 1 + math.floor(stats.percent / 5) * card.ability.extra.per_five
        return { vars = { xmult, stats.percent } }
    end,
    calculate = function(self, card, context)
        if context.repetition and context.cardarea == G.play and context.scoring_hand then
            local eff_phase = AO.get_effective_phase()
            if eff_phase >= 3 then
                local first_venom = nil
                for _, c in ipairs(context.scoring_hand) do
                    if AO.is_venom(c) then
                        first_venom = c
                        break
                    end
                end
                if first_venom and context.other_card == first_venom then
                    return {
                        message = AO.loc('ao_msg_again', 'Again!'),
                        repetitions = 1,
                        card = card
                    }
                end
            end
        end

        if context.joker_main then
            local _, stats = AO.get_effective_phase()
            local xmult = 1 + math.floor(stats.percent / 5) * card.ability.extra.per_five
            if xmult > 1 then
                return {
                    x_mult = xmult
                }
            end
        end
    end
}

-- #13 Emperor Joker (2000) - Rare (Variant A: Omnipotent in Phase 3-4 / Weak in Phase 1-2)
SMODS.Joker {
    key = 'emperor',
    atlas = 'jokers',
    pos = { x = 7, y = 0 },
    rarity = 3,
    cost = 9,
    blueprint_compat = true,
    config = { extra = { xmult = 1.0, step = 0.25 } },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_ao_venom
        local eff_phase = AO.get_effective_phase()
        local status = (eff_phase >= 3)
            and AO.loc('ao_status_powerful', 'Omnipotent')
            or AO.loc('ao_status_weak', 'Weak')
        return { vars = { card.ability.extra.xmult, card.ability.extra.step, status } }
    end,
    calculate = function(self, card, context)
        if context.before and not context.blueprint then
            local eff_phase = AO.get_effective_phase()
            if eff_phase >= 3 then
                local in_played = {}
                if context.full_hand then
                    for _, c in ipairs(context.full_hand) do
                        in_played[c] = true
                    end
                end

                local other_venoms = {}
                local played_venoms = {}
                if G.playing_cards then
                    for _, c in ipairs(G.playing_cards) do
                        if AO.is_venom(c) then
                            if in_played[c] then
                                table.insert(played_venoms, c)
                            else
                                table.insert(other_venoms, c)
                            end
                        end
                    end
                end

                if (#other_venoms + #played_venoms) >= 2 then
                    for i = 1, 2 do
                        local pool = (#other_venoms > 0) and other_venoms or played_venoms
                        local pick_idx = math.random(#pool)
                        local chosen = table.remove(pool, pick_idx)
                        AO.cure_card(chosen, true)
                    end
                    card.ability.extra.xmult = card.ability.extra.xmult + card.ability.extra.step
                    return {
                        message = AO.loc('ao_msg_feast', 'Omnipotent!') .. ' X' .. tostring(card.ability.extra.xmult),
                        colour = G.C.PURPLE,
                        card = card
                    }
                end
            else
                if card.ability.extra.xmult > 1.0 then
                    card.ability.extra.xmult = math.max(1.0, card.ability.extra.xmult - card.ability.extra.step)
                    return {
                        message = AO.loc('ao_msg_weak', 'Weak!') .. ' -X' .. tostring(card.ability.extra.step),
                        colour = G.C.RED,
                        card = card
                    }
                else
                    return {
                        message = AO.loc('ao_msg_weak', 'Weak!'),
                        colour = G.C.RED,
                        card = card
                    }
                end
            end
        end

        if context.joker_main and card.ability.extra.xmult > 1 then
            return {
                x_mult = card.ability.extra.xmult
            }
        end
    end
}
