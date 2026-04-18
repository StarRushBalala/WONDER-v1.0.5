local jokerInfo = {
	key = "prosopagnosia",
	pos = { x = 0, y = 0 },
	rarity = 1,
	cost = 5,
	immutable = true,
	atlas = "PLH",
	init = function(self)
		local cgi_ref = Card.get_id
		override_maximized = false
		function Card:get_id()
			local id = cgi_ref(self)
			if next(find_joker("prosopagnosia")) and not override_maximized then
				if id == 11 or id == 12 then
					id = 13
                end
			end
			return id
		end
		-- thanks cryptid for fixing thing i dont know how to
		local gui_vd = G.UIDEF.view_deck
		function G.UIDEF.view_deck(unplayed_only)
			override_maximized = true
			local ret_value = gui_vd(unplayed_only)
			override_maximized = false
			return ret_value
		end
	end,
}

return jokerInfo