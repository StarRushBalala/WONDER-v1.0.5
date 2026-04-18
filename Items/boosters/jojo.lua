SMODS.Booster{
    key = 'jojo_pack',
    atlas = "tarots",
    pos = {x = 1, y = 3},
    config = {
        extra = 1,
        choose = 1
    },
    groupe_key = "jojockers",
    cost = 4,
    weight = 1,
    draw_hand = false,
    kind = "JojoPack",
    loc_txt = {
        name = "Jojo's Pack",
        text = { "Choose {C:attention}#1#{} out of {C:attention}#2#{}",
                "Bizzare JoJokers", },
        group_name = {"Choose your jojockers"},
    },

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.choose, card.ability.extra } }
    end,

    ease_background_colour = function(self)
		ease_colour(G.C.STAR, G.C.COOL_BLACK)
		ease_background_colour({ new_colour = HEX('0DA14B'), special_colour = HEX('370E45'), contrast = 2 })
	end,

	update_pack = function(self, dt)
		ease_colour(G.C.STAR, G.C.COOL_BLACK)
		ease_background_colour({ new_colour = HEX('0DA14B'), special_colour = HEX('370E45'), contrast = 2 })
		SMODS.Booster.update_pack(self, dt)
	end,

    create_card = function(self, card)
        return {
            set = "jojockers", 
            area = G.pack_cards, 
            skip_materialize = false, 
            soulable = false, 
            key_append = "jojo", 
            edition = true,
        }
    end,
    select_card = 'jokers',

    in_pool = function() return true end
}