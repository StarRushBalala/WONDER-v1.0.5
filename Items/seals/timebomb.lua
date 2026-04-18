local sealInfo = {
	key = "timebomb_seal",
	badge_colour = HEX("000000"),
	config = {extra = {xmult = 3, rounds = 3}},
	atlas = "PLH2",
	pos = { x = 4, y = 5 },
    loc_txt = {
        name = "Time Bomb",
		label = 'Time Bomb',
        text = {
            "{X:mult,C:white}X3{} Mult",
            "Will be {C:mult}destroyed{} in {C:attention}3 rounds{}.",
			" ",
            "{C:inactive}Idea and Art",
			"{C:inactive}by {C:dark_edition}StarRush{}.", 
            "{C:inactive}Code",
			"{C:inactive}by {C:dark_edition}StarRush{}.", 
        },
    },

    loc_vars = function(self, info_queue, center)
		return {
			vars = {
			},
		}
	end,
	calculate = function(self, card, context)
		local rounds = 3
		if context.destroying_card and context.cardarea == G.play and context.destroy_card == card then
			if
			card.will_shatter = true
			G.E_MANAGER:add_event(Event({
				trigger = "before",
				delay = 0.0,
				func = function()
					if G.GAME.last_hand_played then
					end
					return true
				end,
			}))
			return {
                remove = true,
            }
		end
		if context.cardarea == G.play and context.main_scoring then
			return {
				xmult = 3
            }
		end
	end,
}

return sealInfo