local jokerInfo = {
	key = 'spoonful',
	config = {extra = {extrachoices = 0}},
	pos = { x = 4, y = 4 },
	cost = 12,
	rarity = 3,
	unlocked = true,
	blueprint_compat = false,
	atlas = 'PLH',
	pools = {["dydb_additions"] = true, ["dydb_packs"] = true, ["shitposts"] = true},
    loc_vars = function(self, info_queue, center)
        return {vars = {}}
    end,
	calculate = function(self, card, context)
        if context.open_booster and not context.blueprint and not context.retrigger then
			play_sound("dydb_ice_cream", 1, 0.7)
			return {
				message = 'Hey dog',
				message = 'Can i get',
				message = 'Some ice cream ?',
			}
		end
	end,
}

return jokerInfo