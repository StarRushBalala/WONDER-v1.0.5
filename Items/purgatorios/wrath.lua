local tarotInfo = {	
	key = 'wrath',
	set = 'purgatorio',
	pos = { x = 0, y = 0 },
	soul_pos = { x = 0, y = 4 },
	atlas = 'PLH2',
	cost = 10,
	unlocked = true,
	loc_vars = function(self, info_queue, card)
		return {
			vars = {
				card.ability.extra.h_size
			},
		}
	end,
	discovered = true,
    config = { extra = {h_size = -2} },

	can_use = function(self, card)
		return true
	end,

	use = function(self, card, area, copier)

		G.hand:change_size(card.ability.extra.h_size)

		delay(0.4)
		G.E_MANAGER:add_event(Event({
			trigger = "after",
			delay = 0.4,
			func = function()
				play_sound("timpani")
				local card = create_card("Joker", G.jokers, nil, nil, nil, nil, 'j_dydb_wrath', "dydb_wrath")
				card:add_to_deck()
				G.jokers:emplace(card)
				card:juice_up(0.3, 0.5)
				return true
			end,
		}))
		delay(0.6)
	end,
}

return tarotInfo