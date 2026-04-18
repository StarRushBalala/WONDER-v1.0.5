if not Dumb_yet_Dumber then 
    Dumb_yet_Dumber = {}
end

Dumb_yet_Dumber = {
    show_options_button = true,
}

Dumb_yet_Dumber = SMODS.current_mod
Dumb_yet_Dumber_config = Dumb_yet_Dumber.config 
Dumb_yet_Dumber.enabled = copy_table(Dumb_yet_Dumber_config)
conf = SMODS.current_mod.config

SMODS.current_mod.optional_features = {
	retrigger_joker = true
}

--Colors

G.C.COOL_BLACK = HEX("253342")
G.C.STAR = HEX('A414C8')
G.C.EPIC = HEX("febe00")
G.C.ASCENDANT = HEX('ffc8dd')   --PLH
G.C.ZODIAC = HEX('A7D4E2')
G.C.OUTER_COLOR = SMODS.Gradients.dydb_OUTER
G.C.INNER_COLOR = SMODS.Gradients.dydb_INNER
G.C.mid_flash = 0
G.C.vort_time = 7
G.C.vort_speed = 0.4


SMODS.ConsumableType {
    key = "purgatorio", 
    collection_rows = {3,5}, 
    primary_colour = HEX('ffc8dd'), 
    secondary_colour = HEX('ffc8dd'), 
    loc_txt = { 
        collection = "Purgatorio",
        label = "Purgatorio",
        name = "Purgatorio",
        undiscovered = {
            name = "?",
            text = {
                "Purchase or use",
                "this card in an",
                "unseeded run to",
                "learn what it does" 
            }
        },
    },
}
SMODS.ConsumableType {
    key = "zodiac", 
    collection_rows = {5,7},
    primary_colour = HEX('FBDC9E'), 
    secondary_colour = HEX('FBDC9E'), 
    loc_txt = { 
        collection = "Zodiacs",
        label = "Zodiacs",
        name = "Zodiacs",
        undiscovered = {
            name = "?",
            text = {
                "Purchase or use",
                "this card in an",
                "unseeded run to",
                "learn what it does" 
            }
        },
    },
}

SMODS.Sound {                       --menu music
    key = 'music_jersey',
    path = 'music_jersey.ogg', 
    volume = 1.4,
    pitch = 0.96,
    select_music_track = function(self)
        if G.STATE == G.STATES.MENU or G.STATE == 11 then
            return 100  
        end
        return nil  
    end
}

local files = {
    "Lib/Utility.lua",
    "Lib/overrides.lua",
    "Lib/compat.lua",
    "Lib/pools.lua",
    "Lib/items.lua",
    "Lib/sounds.lua",
    "Lib/misc.lua",
    "Lib/suits.lua",
    "lib/atlases.lua",
    "Lib/ascended.lua",
    "Lib/omeganum.lua",
    "Items/Rarity.lua",
    "Lib/menu.lua",
    "Lib/jenlib.lua",
    "Lib/https.lua",
    "Lib/hooks.lua",

    "Items/scoreoperator.lua",
    "Items/Misc.lua",
    "Items/Challenges.lua",
    "Items/Tags.lua",
    "Items/Sleeves.lua",

}

if Dumb_yet_Dumber.config.big_num_effect then
    assert(SMODS.load_file("Lib/transcendence.lua"))()
end

for _, file in ipairs(files) do
    assert(SMODS.load_file(file))()
end
