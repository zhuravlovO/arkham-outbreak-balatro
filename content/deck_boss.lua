--- Arkham Deck, Showcase Challenge & Infected Batman Boss Blind (Arkham Knight)

SMODS.Back {
    key = 'arkham',
    atlas = 'decks',
    pos = { x = 0, y = 0 },
    config = { starting_venom = 10 },
    apply = function(self)
        G.E_MANAGER:add_event(Event({
            func = function()
                if G.playing_cards and #G.playing_cards > 0 then
                    local pool = {}
                    for _, c in ipairs(G.playing_cards) do
                        table.insert(pool, c)
                    end
                    local count = math.min(10, #pool)
                    for i = 1, count do
                        local idx = math.random(#pool)
                        local chosen = table.remove(pool, idx)
                        chosen:set_ability(G.P_CENTERS.m_ao_venom, nil, true)
                    end
                end
                if G.consumeables then
                    local c1 = SMODS.create_card({ set = 'Tarot', key = 'c_ao_smilex', area = G.consumeables })
                    c1:add_to_deck()
                    G.consumeables:emplace(c1)
                    local c2 = SMODS.create_card({ set = 'Tarot', key = 'c_ao_antidote', area = G.consumeables })
                    c2:add_to_deck()
                    G.consumeables:emplace(c2)
                end
                return true
            end
        }))
    end
}

SMODS.Challenge {
    key = 'arkham_demo',
    jokers = {
        { id = 'j_ao_silver_age' },
        { id = 'j_ao_serious_house' },
        { id = 'j_ao_digital_parasite' },
        { id = 'j_ao_tourist' }
    },
    consumeables = {
        { id = 'c_ao_smilex' },
        { id = 'c_ao_antidote' }
    },
    rules = {
        custom = {
            { id = 'ao_demo_rule' }
        }
    },
    apply = function(self)
        G.E_MANAGER:add_event(Event({
            func = function()
                if G.GAME and not G.GAME.ao_demo_initialized and G.playing_cards and #G.playing_cards > 0 then
                    G.GAME.ao_demo_initialized = true
                    local pool = {}
                    for _, c in ipairs(G.playing_cards) do
                        table.insert(pool, c)
                    end
                    local count = math.min(16, #pool)
                    for i = 1, count do
                        local idx = math.random(#pool)
                        local chosen = table.remove(pool, idx)
                        chosen:set_ability(G.P_CENTERS.m_ao_venom, nil, true)
                    end
                end
                return true
            end
        }))
    end
}

SMODS.Blind {
    key = 'infected_batman',
    atlas = 'blinds',
    pos = { x = 0, y = 0 },
    boss = { min = 2, max = 10 },
    boss_colour = HEX('1B5E20'),
    dollars = 5,
    mult = 2,
    set_blind = function(self)
        if G.GAME then
            G.GAME.ao_batman_turn = 0
            G.GAME.ao_boss_phase_boost = 0
        end
    end,
    press_play = function(self)
        if G.GAME then
            G.GAME.ao_batman_turn = (G.GAME.ao_batman_turn or 0) + 1
            if G.GAME.ao_batman_turn % 2 == 0 then
                G.GAME.ao_boss_phase_boost = 1
            else
                G.GAME.ao_boss_phase_boost = 0
            end
            if G.GAME.blind then
                G.GAME.blind:wiggle()
            end
        end
    end,
    defeat = function(self)
        if G.GAME then
            G.GAME.ao_batman_turn = 0
            G.GAME.ao_boss_phase_boost = 0
        end
    end,
    disable = function(self)
        if G.GAME then
            G.GAME.ao_batman_turn = 0
            G.GAME.ao_boss_phase_boost = 0
        end
    end
}
