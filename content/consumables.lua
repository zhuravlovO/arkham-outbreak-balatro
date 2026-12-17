--- Tarot Consumables: Smilex Flask & Wayne's Antidote

SMODS.Consumable {
    key = 'smilex',
    set = 'Tarot',
    atlas = 'consumables',
    pos = { x = 0, y = 0 },
    cost = 3,
    config = { max_highlighted = 3 },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_ao_venom
        return { vars = { card.ability.max_highlighted } }
    end,
    can_use = function(self, card)
        return G.hand and #G.hand.highlighted > 0 and #G.hand.highlighted <= card.ability.max_highlighted
    end,
    use = function(self, card, area, copier)
        local targets = {}
        for i = 1, #G.hand.highlighted do
            targets[i] = G.hand.highlighted[i]
        end
        for i = 1, #targets do
            local percent = 1.15 - (i - 0.999) / (#targets - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    targets[i]:flip()
                    play_sound('card1', percent)
                    targets[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        delay(0.2)
        for i = 1, #targets do
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.1,
                func = function()
                    AO.infect_card(targets[i], 'smilex', true)
                    return true
                end
            }))
        end
        for i = 1, #targets do
            local percent = 0.85 + (i - 0.999) / (#targets - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    targets[i]:flip()
                    play_sound('tarot2', percent, 0.6)
                    targets[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                G.hand:unhighlight_all()
                return true
            end
        }))
        delay(0.3)
    end
}

SMODS.Consumable {
    key = 'antidote',
    set = 'Tarot',
    atlas = 'consumables',
    pos = { x = 1, y = 0 },
    cost = 3,
    config = { max_highlighted = 3, cash_per = 2 },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_ao_venom
        return { vars = { card.ability.max_highlighted, card.ability.cash_per } }
    end,
    can_use = function(self, card)
        if not (G.hand and #G.hand.highlighted > 0 and #G.hand.highlighted <= card.ability.max_highlighted) then
            return false
        end
        for _, c in ipairs(G.hand.highlighted) do
            if AO.is_venom(c) then
                return true
            end
        end
        return false
    end,
    use = function(self, card, area, copier)
        local targets = {}
        for i = 1, #G.hand.highlighted do
            if AO.is_venom(G.hand.highlighted[i]) then
                table.insert(targets, G.hand.highlighted[i])
            end
        end
        for i = 1, #targets do
            local percent = 1.15 - (i - 0.999) / (#targets - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    targets[i]:flip()
                    play_sound('card1', percent)
                    targets[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        delay(0.2)
        local cured = #targets
        for i = 1, #targets do
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.1,
                func = function()
                    AO.cure_card(targets[i], true)
                    return true
                end
            }))
        end
        if cured > 0 then
            ease_dollars(cured * card.ability.cash_per)
        end
        for i = 1, #targets do
            local percent = 0.85 + (i - 0.999) / (#targets - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({
                trigger = 'after',
                delay = 0.15,
                func = function()
                    targets[i]:flip()
                    play_sound('tarot2', percent, 0.6)
                    targets[i]:juice_up(0.3, 0.3)
                    return true
                end
            }))
        end
        G.E_MANAGER:add_event(Event({
            trigger = 'after',
            delay = 0.2,
            func = function()
                G.hand:unhighlight_all()
                return true
            end
        }))
        delay(0.3)
    end
}
