--- Core Engine: Venom, 4-Phase Madness Epidemic System & Live HUD Indicator

AO = AO or {}

AO.PHASE_FALLBACK = {
    [1] = "Incubation",
    [2] = "Psychosis",
    [3] = "Anarchy",
    [4] = "Incurable Madness"
}

AO.PHASE_RGBA = {
    [1] = { 0.18, 0.80, 0.44, 1.0 }, -- Green
    [2] = { 0.95, 0.61, 0.07, 1.0 }, -- Orange
    [3] = { 0.91, 0.30, 0.24, 1.0 }, -- Red
    [4] = { 0.69, 0.35, 0.95, 1.0 }, -- Purple
}

--- Safe localization lookup with fallback string
function AO.loc(key, fallback)
    if localize then
        local ok, res = pcall(localize, key)
        if ok and type(res) == 'string' and res ~= 'ERROR' and res ~= '' then
            return res
        end
    end
    return fallback or key
end

--- Check whether a playing card currently has the Venom enhancement
function AO.is_venom(card)
    if not card then return false end
    if SMODS.has_enhancement then
        return SMODS.has_enhancement(card, 'm_ao_venom')
    end
    return card.config and card.config.center_key == 'm_ao_venom'
end

--- Compute deck-wide Epidemic percentage and raw phase (1..4)
function AO.get_epidemic_stats()
    local venom_count = 0
    local total_count = 0
    if G.playing_cards then
        total_count = #G.playing_cards
        for _, c in ipairs(G.playing_cards) do
            if AO.is_venom(c) then
                venom_count = venom_count + 1
            end
        end
    end
    local percent = 0
    if total_count > 0 then
        percent = math.floor((venom_count / total_count) * 100 + 0.5)
    end

    local phase = 1
    if percent >= 80 then
        phase = 4
    elseif percent >= 55 then
        phase = 3
    elseif percent >= 25 then
        phase = 2
    end

    return {
        venom = venom_count,
        total = total_count,
        percent = percent,
        phase = phase
    }
end

--- Effective phase includes temporary boosts (e.g., Infected Batman's Joker Blood turn)
function AO.get_effective_phase()
    local stats = AO.get_epidemic_stats()
    local boost = (G.GAME and G.GAME.ao_boss_phase_boost) or 0
    local eff = math.min(4, stats.phase + boost)
    return eff, stats
end

function AO.get_phase_name(phase)
    local p = phase or 1
    return AO.loc('ao_phase_' .. tostring(p), AO.PHASE_FALLBACK[p] or "Incubation")
end

--- Check if a specific active (non-debuffed) Joker is owned
function AO.has_active_joker(key)
    if not (G.jokers and G.jokers.cards) then return false end
    for _, j in ipairs(G.jokers.cards) do
        if j.config and j.config.center_key == key and not j.debuff then
            return true
        end
    end
    return false
end

--- Variant A: Emperor Joker is Omnipotent in Phases 3-4 (55%+) and suppresses Phase 3-4 debuffs
function AO.is_emperor_powerful()
    local eff_phase = AO.get_effective_phase()
    return eff_phase >= 3 and AO.has_active_joker('j_ao_emperor')
end

function AO.are_debuffs_suppressed()
    return AO.is_emperor_powerful()
end

--- Notify Tourist Jokers whenever a card becomes infected with Venom
function AO.notify_card_infected(card, source)
    if not (G.jokers and G.jokers.cards) then return end
    local eff_phase = AO.get_effective_phase()
    local gain = (eff_phase >= 3) and 4 or 2
    for _, j in ipairs(G.jokers.cards) do
        if j.config and j.config.center_key == 'j_ao_tourist' and not j.debuff then
            j.ability.extra.mult = (j.ability.extra.mult or 0) + gain
            G.E_MANAGER:add_event(Event({
                func = function()
                    card_eval_status_text(j, 'extra', nil, nil, nil, {
                        message = '+' .. tostring(gain) .. ' Mult',
                        colour = G.C.MULT
                    })
                    return true
                end
            }))
        end
    end
end

--- Infect a playing card with Venom enhancement
function AO.infect_card(card, source, silent)
    if not card or AO.is_venom(card) then return false end
    if not (G.P_CENTERS and G.P_CENTERS.m_ao_venom) then return false end
    card:set_ability(G.P_CENTERS.m_ao_venom, nil, true)
    if not silent then
        G.E_MANAGER:add_event(Event({
            func = function()
                card:juice_up(0.3, 0.4)
                return true
            end
        }))
    end
    AO.notify_card_infected(card, source)
    return true
end

--- Cure a Venom playing card back to a regular card
function AO.cure_card(card, silent)
    if not card or not AO.is_venom(card) then return false end
    card:set_ability(G.P_CENTERS.c_base, nil, true)
    if not silent then
        G.E_MANAGER:add_event(Event({
            func = function()
                card:juice_up(0.3, 0.4)
                return true
            end
        }))
    end
    return true
end

--- Helper to safely debuff/undebuff cards for Phase 4 Overload
function AO.set_overload_debuff(card, flag)
    if not card then return end
    card.ability.ao_overloaded = flag
    if SMODS.debuff_card then
        SMODS.debuff_card(card, flag, 'ao_overload')
    else
        card:set_debuff(flag)
    end
end

-- =========================================================
-- LIVE HUD WIDGET: Epidemic Phase Icon + % + Phase Name
-- =========================================================
AO.hud_state = {
    line1 = "Epidemic: 0%",
    line2 = "Incubation",
    last_phase = -1,
    color = { 0.18, 0.80, 0.44, 1.0 }
}

function AO.remove_hud()
    if AO.hud_box then
        pcall(function() AO.hud_box:remove() end)
        AO.hud_box = nil
    end
    AO.hud_sprite = nil
    AO.hud_state.last_phase = -1
end

function AO.create_hud()
    if AO.hud_box or not (G.ROOM_ATTACH and UIBox) then return end
    local atlas = G.ASSET_ATLAS and (G.ASSET_ATLAS['ao_phases'] or G.ASSET_ATLAS['phases'])
    local icon_node = nil
    if atlas and Sprite then
        AO.hud_sprite = Sprite(0, 0, 0.68, 0.68, atlas, { x = 0, y = 0 })
        AO.hud_sprite.states.hover.can = false
        AO.hud_sprite.states.click.can = false
        icon_node = {
            n = G.UIT.C,
            config = { align = "cm", padding = 0.04 },
            nodes = {
                { n = G.UIT.O, config = { object = AO.hud_sprite } }
            }
        }
    end

    local row_nodes = {}
    if icon_node then
        table.insert(row_nodes, icon_node)
    end
    table.insert(row_nodes, {
        n = G.UIT.C,
        config = { align = "cl", padding = 0.03 },
        nodes = {
            {
                n = G.UIT.R,
                config = { align = "cl" },
                nodes = {
                    {
                        n = G.UIT.T,
                        config = {
                            ref_table = AO.hud_state,
                            ref_value = "line1",
                            scale = 0.34,
                            colour = AO.hud_state.color,
                            shadow = true
                        }
                    }
                }
            },
            {
                n = G.UIT.R,
                config = { align = "cl" },
                nodes = {
                    {
                        n = G.UIT.T,
                        config = {
                            ref_table = AO.hud_state,
                            ref_value = "line2",
                            scale = 0.28,
                            colour = G.C.UI.TEXT_LIGHT,
                            shadow = true
                        }
                    }
                }
            }
        }
    })

    local definition = {
        n = G.UIT.ROOT,
        config = {
            align = "cm",
            padding = 0.06,
            r = 0.12,
            colour = AO.hud_state.color,
            emboss = 0.05
        },
        nodes = {
            {
                n = G.UIT.R,
                config = {
                    align = "cm",
                    padding = 0.08,
                    r = 0.1,
                    colour = G.C.BLACK,
                    minw = 2.65
                },
                nodes = row_nodes
            }
        }
    }

    AO.hud_box = UIBox {
        definition = definition,
        config = {
            align = "tr",
            major = G.ROOM_ATTACH,
            offset = { x = -2.6, y = 4 },
            bond = "Weak"
        }
    }
end

function AO.update_hud()
    if G.STAGE == G.STAGES.RUN and G.HUD and G.playing_cards then
        if not AO.hud_box then
            pcall(AO.create_hud)
        end
        if AO.hud_box then
            local eff_phase, stats = AO.get_effective_phase()
            local shield = AO.are_debuffs_suppressed() and (" [" .. AO.loc('ao_hud_shield', 'IMMUNE') .. "]") or ""
            AO.hud_state.line1 = AO.loc('ao_hud_title', 'Epidemic') .. ": " .. tostring(stats.percent) .. "%"
            AO.hud_state.line2 = AO.get_phase_name(eff_phase) .. shield

            if AO.hud_state.last_phase ~= eff_phase then
                AO.hud_state.last_phase = eff_phase
                local col = AO.PHASE_RGBA[eff_phase] or AO.PHASE_RGBA[1]
                AO.hud_state.color[1] = col[1]
                AO.hud_state.color[2] = col[2]
                AO.hud_state.color[3] = col[3]
                AO.hud_state.color[4] = col[4]
                if AO.hud_sprite then
                    AO.hud_sprite:set_sprite_pos({ x = eff_phase - 1, y = 0 })
                end
            end
        end
    else
        if AO.hud_box then
            AO.remove_hud()
        end
    end
end

-- Hook Game:update once to keep HUD synced safely
if not AO._hooked_game_update then
    AO._hooked_game_update = true
    local orig_game_update = Game.update
    function Game:update(dt)
        orig_game_update(self, dt)
        pcall(AO.update_hud)
    end
end

-- =========================================================
-- Global Mod Calculation Hook
-- =========================================================
SMODS.current_mod.calculate = function(self, context)
    -- 0. Guarantee Arkham Outbreak (Demo) Challenge starts with 16 Venom cards
    if context.setting_blind and G.GAME and G.GAME.challenge
        and string.find(tostring(G.GAME.challenge), 'arkham_demo')
        and not G.GAME.ao_demo_initialized then
        G.GAME.ao_demo_initialized = true
        if G.playing_cards and #G.playing_cards > 0 then
            local pool = {}
            for _, c in ipairs(G.playing_cards) do
                if not AO.is_venom(c) then
                    table.insert(pool, c)
                end
            end
            local count = math.min(16, #pool)
            for i = 1, count do
                local idx = math.random(#pool)
                local chosen = table.remove(pool, idx)
                chosen:set_ability(G.P_CENTERS.m_ao_venom, nil, true)
            end
        end
    end

    -- 1. Start of Blind: Phase 4 "-1 Discard" penalty (suppressed if Emperor Joker is Omnipotent)
    if context.setting_blind then
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.25,
            func = function()
                local eff_phase = AO.get_effective_phase()
                if eff_phase >= 4 and not AO.are_debuffs_suppressed() then
                    if G.GAME.current_round and G.GAME.current_round.discards_left > 0 then
                        ease_discard(-1)
                    end
                end
                return true
            end
        }))
    end

    -- 2. Hand Drawn: Phase 3 (1 card) & Phase 4 (2 cards) Hallucination face-down debuff
    if context.hand_drawn and G.hand and G.hand.cards then
        local eff_phase = AO.get_effective_phase()
        if eff_phase >= 3 and not AO.are_debuffs_suppressed() then
            local target_flipped = (eff_phase >= 4) and 2 or 1
            local currently_flipped = 0
            local face_up = {}
            for _, c in ipairs(G.hand.cards) do
                if c.facing == 'back' then
                    currently_flipped = currently_flipped + 1
                else
                    table.insert(face_up, c)
                end
            end
            local to_flip = target_flipped - currently_flipped
            while to_flip > 0 and #face_up > 0 do
                local idx = math.random(#face_up)
                local chosen = table.remove(face_up, idx)
                if chosen and chosen.facing ~= 'back' then
                    chosen:flip()
                end
                to_flip = to_flip - 1
            end
        end
    end

    -- 3. Before Scoring: Phase 4 Overload (1 in 4 chance for played Venom card to glitch this round)
    if context.before and context.scoring_hand then
        local eff_phase = AO.get_effective_phase()
        if eff_phase >= 4 and not AO.are_debuffs_suppressed() then
            local prob = (G.GAME and G.GAME.probabilities and G.GAME.probabilities.normal) or 1
            for _, c in ipairs(context.scoring_hand) do
                if AO.is_venom(c) and not c.debuff then
                    if pseudorandom('ao_overload') < prob / 4 then
                        AO.set_overload_debuff(c, true)
                        card_eval_status_text(c, 'extra', nil, nil, nil, {
                            message = AO.loc('ao_msg_overload', 'OVERLOAD!'),
                            colour = G.C.PURPLE
                        })
                    end
                end
            end
        end
    end

    -- 4. After Scoring: Venom right-neighbor spread, Clean Hand (Variant A), and Boss Blind turns
    if context.after and context.scoring_hand then
        local eff_phase = AO.get_effective_phase()
        local prob = (G.GAME and G.GAME.probabilities and G.GAME.probabilities.normal) or 1

        local was_venom = {}
        for i, c in ipairs(context.scoring_hand) do
            was_venom[i] = AO.is_venom(c)
        end

        local guaranteed = AO.has_active_joker('j_ao_pale_man') or (eff_phase >= 4 and not AO.are_debuffs_suppressed())
        local denom = (eff_phase >= 3) and 2 or 3

        for i = 1, #context.scoring_hand - 1 do
            if was_venom[i] then
                local neighbor = context.scoring_hand[i + 1]
                if neighbor and not AO.is_venom(neighbor) then
                    if guaranteed or (pseudorandom('ao_spread') < prob / denom) then
                        if AO.infect_card(neighbor, 'spread') then
                            card_eval_status_text(neighbor, 'extra', nil, nil, nil, {
                                message = AO.loc('ao_msg_venom', 'Venom!'),
                                colour = G.C.GREEN
                            })
                        end
                    end
                end
            end
        end

        local played_venom_count = 0
        if context.full_hand then
            for _, c in ipairs(context.full_hand) do
                if AO.is_venom(c) then
                    played_venom_count = played_venom_count + 1
                end
            end
        end
        if played_venom_count == 0 and G.hand and G.hand.cards then
            local hand_venoms = {}
            for _, c in ipairs(G.hand.cards) do
                if AO.is_venom(c) then
                    table.insert(hand_venoms, c)
                end
            end
            if #hand_venoms > 0 then
                local target = pseudorandom_element(hand_venoms, pseudoseed('ao_clean_hand'))
                if target and AO.cure_card(target) then
                    card_eval_status_text(target, 'extra', nil, nil, nil, {
                        message = AO.loc('ao_msg_clean_hand', 'Clean Hand!'),
                        colour = G.C.BLUE
                    })
                end
            end
        end

        if G.GAME and G.GAME.blind and G.GAME.blind.config and G.GAME.blind.config.blind
            and G.GAME.blind.config.blind.key == 'bl_ao_infected_batman'
            and not G.GAME.blind.disabled then
            local turn = G.GAME.ao_batman_turn or 1
            if turn % 2 == 1 then
                for _, c in ipairs(context.scoring_hand) do
                    if AO.is_venom(c) then
                        AO.cure_card(c)
                        card_eval_status_text(c, 'extra', nil, nil, nil, {
                            message = AO.loc('ao_msg_purged', 'Purged!'),
                            colour = G.C.BLUE
                        })
                    end
                end
            else
                for _, c in ipairs(context.scoring_hand) do
                    if not AO.is_venom(c) then
                        AO.infect_card(c, 'boss')
                        card_eval_status_text(c, 'extra', nil, nil, nil, {
                            message = AO.loc('ao_msg_joker_blood', 'Joker Blood!'),
                            colour = G.C.GREEN
                        })
                    end
                end
            end
        end
    end

    -- 5. End of Round: Clean up temporary Overload debuffs and round state flags
    if context.end_of_round and context.main_eval then
        if G.playing_cards then
            for _, c in ipairs(G.playing_cards) do
                if c.ability and c.ability.ao_overloaded then
                    AO.set_overload_debuff(c, false)
                end
            end
        end
        if G.GAME then
            G.GAME.ao_boss_phase_boost = 0
            G.GAME.ao_batman_turn = 0
        end
    end
end
