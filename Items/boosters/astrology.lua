SMODS.Booster {
	key = "astrology_pack",
	kind = 'dydb_astrology',
	atlas = "tarots",
	pos = { x = 0, y = 3 },
	config = { extra = 3, choose = 1 },
	cost = 9,
	weight = 1,
	draw_hand = false,
    loc_txt = {
        name = "Astrology Pack",
        text = { "Choose {C:attention}#1#{} out of {C:attention}#2#{}",
                "{C:zodiac}Zodiac{} cards", },
        group_name = {"Would you Rather ?"},
    },
	particles = function(self)
        G.booster_pack_sparkles = Particles(1, 1, 0, 0, {
            timer = 0.02,
            scale = 0.2,
            initialize = true,
            lifespan = 5,
            speed = 0.1,
            padding = -2,
            attach = G.ROOM_ATTACH,
            colours = { G.C.WHITE },
            fill = true
        })
        G.booster_pack_sparkles.fade_alpha = 1
        G.booster_pack_sparkles:fade(1, 0)
    end,

    ease_background_colour = function(self)
		ease_colour(G.C.STAR, G.C.COOL_BLACK)
		ease_background_colour({ new_colour = G.C.COOL_BLACK, special_colour = HEX('A7D4E2'), contrast = 2 })
	end,

	update_pack = function(self, dt)
		ease_colour(G.C.STAR, G.C.COOL_BLACK)
		ease_background_colour({ new_colour = HEX('FBDC9E'), special_colour = G.C.COOL_BLACK, contrast = 2 })
		SMODS.Booster.update_pack(self, dt)
	end,

    create_card = function(self, card)
        return {
            set = "zodiac", 
            area = G.pack_cards, 
            skip_materialize = true, 
            soulable = true, 
            key_append = "pref", 
            edition = false,
        }
    end,
    select_card = 'consumeables',

    in_pool = function() return true end
}
