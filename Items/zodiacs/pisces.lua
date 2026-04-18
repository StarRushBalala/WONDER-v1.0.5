local zodiacInfo = {
	key = "pisces",
	set = 'zodiac',
	config = {
		extra = {
			echips = 1.5
        }
	},
	pos = { x = 1, y = 0 },
	cost = 7,
	atlas = "zodiacs",
    unlock = true,

	loc_vars = function(self, info_queue, center)
	end,

	calculate = function(self, card, context)
		local foak = false
		if context.poker_hands and next(context.poker_hands["dydb_Royal_Flush"]) then		--check if hand is foak
			foak = true
		end
		if context.before and foak then
			G.E_MANAGER:add_event(Event({
				func = function()
					local spectral_card
					spectral_card = create_card('Spectral', G.consumeables, nil, nil, nil, nil, 'c_black_hole', nil, nil, negative)
					spectral_card:add_to_deck()
					G.consumeables:emplace(spectral_card) 
					card:juice_up(.5, .5)
					return true
				end
			}))
			return {message = 'Created !', colour = G.C.ZODIAC}
		end
        if context.joker_main and #SMODS.find_card('j_dydb_euphorixx') > 0 then
            return {echips = card.ability.extra.echips}
        end
	end,
}

return zodiacInfo