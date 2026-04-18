local zodiacInfo = {
	key = "libra",
	set = 'zodiac',
	config = {
		extra = {
			odds = 10,
			echips = 1.5
        }
	},
	pos = { x = 0, y = 2 },
	cost = 7,
	atlas = "zodiacs",
    unlock = true,

	loc_vars = function(self, info_queue, card)
		return {
			vars = {
            	(G.GAME.probabilities.normal or 1), 
            	card.ability.extra.odds, 
			}
		}
	end,

	calculate = function(self, card, context)
		local foak = false
		if context.poker_hands and next(context.poker_hands["Flush Five"]) then		--check if hand is foak
			foak = true
		end

        if context.before and foak then
			if pseudorandom('dydb_libra') < (G.GAME.probabilities.normal or 1) / card.ability.extra.odds then
				local hand = context.full_hand or context.scoring_hand
				local c1 = hand[1]
				local enhancement = SMODS.get_enhancements(c1)

				for k, v in ipairs(context.scoring_hand) do
					if enhancement and next(enhancement) then
						for enh_key, _ in pairs(enhancement) do
							v:set_ability(enh_key, nil, true)
						end
					end
					if c1.seal then
						v:set_seal(c1.seal, true)
					end
					if c1.edition then
						v:set_edition(c1.edition, true)
					end
					G.E_MANAGER:add_event(Event({
						func = function()
							card:juice_up()
							return true
						end,
					}))
				end
				return {message = 'Changed !', colour = G.C.ZODIAC}
			else
				return {message = 'Nope !', colour = G.C.ZODIAC}
			end
		end
        if context.joker_main and #SMODS.find_card('j_dydb_euphorixx') > 0 then
            return {echips = card.ability.extra.echips}
        end
	end,
}

return zodiacInfo