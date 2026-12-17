--- Venom Enhancement (m_ao_venom)
--- Scales across all 4 phases of the Madness Epidemic

SMODS.Enhancement {
    key = 'venom',
    atlas = 'enhancements',
    pos = { x = 0, y = 0 },
    config = { extra = { chips = 25 } },
    loc_vars = function(self, info_queue, card)
        local eff_phase, stats = AO.get_effective_phase()
        return { vars = { stats.percent, AO.get_phase_name(eff_phase) } }
    end,
    calculate = function(self, card, context)
        if context.main_scoring and context.cardarea == G.play then
            if card.ability and card.ability.ao_overloaded then
                return {
                    message = AO.loc('ao_msg_overload', 'OVERLOAD!'),
                    colour = G.C.PURPLE
                }
            end
            local eff_phase = AO.get_effective_phase()
            if eff_phase == 1 then
                return { chips = 25 }
            elseif eff_phase == 2 then
                return { chips = 40, mult = 4 }
            elseif eff_phase == 3 then
                return { chips = 50, mult = 8 }
            else
                return { chips = 50, x_mult = 1.35 }
            end
        end
    end
}
