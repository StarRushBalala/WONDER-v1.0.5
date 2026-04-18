local itemsToLoad = {
    Joker = {

    --'normal' jokers
        'joker.exe',
        'joker_de_janeiro',
        'ai_joker',
        'mirror',
        'normal_joker',
        'tourist',
        'pokemon',
    --idont remember
        'referee',
        'traveller',
        'pet_rock',
        'hermatite_ring',
        'event_horizon',
    --yotam page 
        'amethyst',
        'diamond',
        'emerald',
    --euphorixx page
        'chocolate_joker',
        'jock',
        'occult_joker',
        'dark_joker',
    --noah & stolas page
        'noahs_arc',
        'bad_alchemy',
        'manipulation',
        'hephaistos',
    --nonight page
        'isometric',
        'city',
        'crash',
        'word_of_the_day',
        'platformer',
        'mirror2',
    --choascity who is this guy
        'day_of_2',
        'banjo',
        'kazooie',
        
    --food & reversed food
        'baguette_de_pain',
        'empty_bag',
        'empty_cone',
        'empty_bol',

    --capitalist jokers
        'labubu1',
        'labubu2',
        'labubu3',
        
    --joker pour les étoiles
        'star_test',
        'celestial_rock',
        'constellation',
        'supernova',
        'xmas_tree',
        'supercluster',

    --shitpost joker
        'lets_go_gambling',
        'jack_black',
        'boy_kisser',
        'not_sigma',
        'four',
        'fish',
        '67_kid',
        'banana',
        'im_out',
        'absolute_joker',
        'spoonful',
        'jimbo_files',
        'statement_dog',
        'stylish_joker',
        'though_puzzle',

    --buddies
        'Théotime',     --greed        mostly done !
        'Robin',        --violence
        'dolly',        -- ??? limbo    ig
        'Noah',         --heresy       done !!!
        'crimson',      --fraud        meh
        'yotam',        --wrath        done !!!
        'stolas',       --gluttony
        'euphorixx',    --teachery     mostly done !
        'starrush',     --lust         done !!!
        'ciel',         --lust         done !!!

    --legendaries
        'pjerrot',
        'doppio',
        "d'or",
        'bogdonoff',
        'rigoletto',

    --tf 
------------------------------------------------------------------//---//---
        'primula',                      --limbo
        'heart_of_lovers',              --lust
        'teeth_of_the_beast',           --glutonny
        'wheathered_mask',              --greed
        'warth',                        --warth
        'not_oil_lamp',                 --heresy
        'determination_knife',          --violence
        'illusion',                     --fraud
        'treachery',                    --treachery
------------------------------------------------------------------//---//---
                                        --limbo
        'lord',                         --lust
        'megagluttony',                 --glutonny
        'midas',                        --greed 
        'megawrath',                    --warth
        'mother_natures_essence',       --heresy
                                        --violence
        --'megafraud',                    --fraud
        'megatreachery',                --treachery

------------------------------------------------------------------//---//---

    --expérimental
        --'galactus',

    },
    Voucher = {
        'overbooster',
        'overvoucher',
        'dark_orb',
        'dark_magic',
        'communism',
        --'test',
    },
    Tarot = {
        'void',
        'river',
        'cocktail',
        'architect',
        'n.i.',
        'a.s.',
    },
    Spectral = {
        'andromeda',
        'essence',
        'time_loop',
        'totoya',
        'the_whatsapp',
        'infinity',
    },
    Planet = {
        --'luna',
    },
    Purgatorio = {
        'lust',
        'gluttony',
        'greed',
        'wrath',
        'heresy',
        'violence',
        'fraud',
        'treachery',
    },
    Zodiac = {
        'scorpio',
        'aries',
        'leo',
        'virgo',
        'gemini',
        'taurus',
        'aquarius',
        'sagittarius',
        'pisces',
        'libra',
        'cancer',
        'capricorn',
    },
    Seal = {
        'banana', 
        'twitter',
        'totoya',
        'youtube',
    },
    Back = {
        'prophecy',
        'night',
        --'power',
        'magician',
        'architect',
        --'negative',           -- for some reason all jokers are misprinted
        'misprinted',
        
    },
    Enhancement = {
        'aqua',
        'freeze',
        'mecha',
        'sand',
        'void',
        'blank',
        'blueprint',
    },
    Edition = {
        'vintage',
        'galactic',
        'whatsapp',
        'evil_whatsapp',
        'missingtexture',
        'misprint',
        'burning',
    },
    Blind = {
        'evil',
        'tribe',
        'awry',
    },
    Booster = {
        'dumb1',
        'dumb2',
        'dumb3',
        'plhpack',
        'shiny1',
        'shiny2',
        'purgpack',
        'astrology',
        'jojo',
        'buddies',
        'shitposts1',
        'shitposts2',
    },
    Alignment = {
        "exemple",
        "none",
    }
}

for item_type, items in pairs(itemsToLoad) do
    for _, item_key in ipairs(items) do
        local item_path = "items/" .. string.lower(item_type) .. "s/" .. item_key .. ".lua"
        local item_init, item_error = SMODS.load_file(item_path)
        
        if item_error then
            sendDebugMessage("[dumb_yet_dumber] Error loading " .. item_type:lower() .. ": " .. item_key .. " - " .. item_error)
        else
            local item_data = item_init and item_init()
            if item_data then
                -- Register the item based on its type
                if item_type == "Joker" then
                    SMODS.Joker(item_data)
                end
                if item_type == "Tarot" or item_type == "Spectral" or item_type == "Planet" then
                    SMODS.Consumable(item_data)
                end
                if item_type == "Purgatorio" or item_type == "Zodiac" then
                    SMODS.Consumable(item_data)
                end
                if item_type == "Voucher" then
                    SMODS.Voucher(item_data)
                end
                if item_type == "Seal" then
                    SMODS.Seal(item_data)
                end
                if item_type == "Back" then
                    SMODS.Back(item_data)
                end
                if item_type == "Enhancement" then
                    SMODS.Enhancement(item_data)
                end
                if item_type == "Edition" then
                    SMODS.Edition(item_data)
                end
                if item_type == 'Blind' then
                    SMODS.Blind(item_data)
                end
                if item_type == 'Booster' then
                    SMODS.Booster(item_data)
                end
                if item_type == 'Alignment' then
                    Baladrone.Alignment(item_data)
                end
                sendDebugMessage("[Wonder] Loaded " .. item_type:lower() .. ": " .. item_key)
            end
        end
    end
end

return function()
    return itemsToLoad
end
