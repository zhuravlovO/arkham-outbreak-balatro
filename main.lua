--- Arkham Outbreak: Main Mod Entry Point
--- Architecture:
---   core/madness.lua        - 4-phase Madness Epidemic engine, HUD indicator & global hooks
---   content/venom.lua       - Venom card enhancement (m_ao_venom)
---   content/jokers.lua      - 8 DC Comics Jokers with Epidemic synergies & cooling valves
---   content/consumables.lua - Smilex Flask & Wayne's Antidote Tarot cards
---   content/deck_boss.lua   - Arkham Deck, Demo Challenge & Infected Batman Boss Blind
---   localization/*.lua      - Full localization (en-us, uk, ru + default fallback)

AO = AO or {}
AO.mod = SMODS.current_mod

-- Register Atlases (1x and 2x sprites are loaded automatically by Steamodded)
SMODS.Atlas {
    key = 'jokers',
    path = 'jokers.png',
    px = 71,
    py = 95
}

SMODS.Atlas {
    key = 'enhancements',
    path = 'enhancements.png',
    px = 71,
    py = 95
}

SMODS.Atlas {
    key = 'consumables',
    path = 'consumables.png',
    px = 71,
    py = 95
}

SMODS.Atlas {
    key = 'decks',
    path = 'decks.png',
    px = 71,
    py = 95
}

SMODS.Atlas {
    key = 'blinds',
    path = 'blinds.png',
    atlas_table = 'ANIMATION_ATLAS',
    px = 34,
    py = 34,
    frames = 21
}

SMODS.Atlas {
    key = 'phases',
    path = 'phases.png',
    px = 34,
    py = 34
}

-- Load modular subsystems in dependency order
assert(SMODS.load_file("core/madness.lua"))()
assert(SMODS.load_file("content/venom.lua"))()
assert(SMODS.load_file("content/jokers.lua"))()
assert(SMODS.load_file("content/consumables.lua"))()
assert(SMODS.load_file("content/deck_boss.lua"))()
