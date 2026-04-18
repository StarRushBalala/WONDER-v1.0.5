local tarotInfo = {	
	key = 'treachery',
	set = 'purgatorio',
	pos = { x = 0, y = 0 },
	soul_pos = { x = 0, y = 4 },
	atlas = 'PLH2',
	cost = 10,
	unlocked = true,
	loc_vars = function(self, info_queue, card)
		return {
			vars = {
			},
		}
	end,
	discovered = true,
    config = { extra = {} },

	can_use = function(self, card)
		return true
	end,

	use = function(self, card, area, copier)

		hand_mod_multchips_all('multchips', 1, 0, false, card)		--thx Dumb_yet_Dumberhem

		delay(0.4)
		G.E_MANAGER:add_event(Event({
			trigger = "after",
			delay = 0.4,
			func = function()
				play_sound("timpani")
				local card = create_card("Joker", G.jokers, nil, nil, nil, nil, 'j_dydb_treachery', "dydb_treachery")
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