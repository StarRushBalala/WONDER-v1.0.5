local backInfo = {
    key = "architect",
    atlas = 'tarots',
    pos = { x = 0, y = 0 },
	apply = function(self)
		ease_dollars(0)
		G.E_MANAGER:add_event(Event({func = function()
			local card2 = create_card('Joker', G.jokers, nil, nil, false, nil, 'j_blueprint', 'architect')
			G.jokers:emplace(card2)
			card2:add_to_deck()
		return true end}))
		delay(0.4)
		G.E_MANAGER:add_event(Event({func = function()
			local card2 = create_card('Tarot', G.consumeables, nil, nil, false, nil, 'c_dydb_architect', 'architect')
			G.consumeables:emplace(card2)
			card2:add_to_deck()
		return true end}))
		G.E_MANAGER:add_event(Event({func = function()
			local card2 = create_card('Tarot', G.consumeables, nil, nil, false, nil, 'c_dydb_architect', 'architect')
			G.consumeables:emplace(card2)
			card2:add_to_deck()
		return true end}))
		delay(0.2)

	end
}
return backInfo
