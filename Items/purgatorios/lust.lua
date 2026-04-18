local tarotInfo = {	
	key = 'lust',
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

		local deletable_jokers = {}
		for k, v in pairs(G.jokers.cards) do
			if not SMODS.is_eternal(v) then
				deletable_jokers[#deletable_jokers + 1] = v
			end
		end
		local _first_dissolve = nil
		G.E_MANAGER:add_event(Event({
			trigger = "before",
			delay = 0.75,
			func = function()
				for k, v in pairs(deletable_jokers) do
					v:start_dissolve(nil, _first_dissolve)
					_first_dissolve = true
				end
				return true
			end,
		}))

		delay(0.4)
		G.E_MANAGER:add_event(Event({
			trigger = "after",
			delay = 0.4,
			func = function()
				play_sound("timpani")
				local card = create_card("Joker", G.jokers, nil, nil, nil, nil, 'j_dydb_heart_of_lovers', "dydb_lust")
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