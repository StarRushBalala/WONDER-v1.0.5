local zodiacInfo = {
	key = "leo",
	set = 'zodiac',
	config = {
		extra = {
			odds = 8,
			echips = 1.5,
        }
	},
	pos = { x = 3, y = 2 },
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
		if context.poker_hands and next(context.poker_hands["Five of a Kind"]) then		--check if hand is foak
			foak = true
		end
		if context.before and context.scoring_hand and foak then
			if pseudorandom('dydb_leo') < (G.GAME.probabilities.normal or 1) / card.ability.extra.odds then
				_card = context.scoring_hand
				local edition = { "e_foil", "e_holo", "e_polychrome", "e_negative", "e_dydb_whatsapp", "e_dydb_evil_whatsapp", "e_dydb_vintage", "e_dydb_galactic", "e_dydb_misprint", "e_dydb_misstext"}
				for k, v in ipairs(context.scoring_hand) do
					v:set_edition(pseudorandom_element(edition, pseudoseed('dydb_leo')), nil, true)
					G.E_MANAGER:add_event(Event({
						func = function()
							card:juice_up()
							return true
						end,
					}))
				end

				G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
					play_sound('holo1')
				return true end}))

				return {message = 'Changed !', colour = G.C.ZODIAC}
			else
				return {message = 'Nope !', colour = G.C.RED}
			end
		end
        if context.joker_main and #SMODS.find_card('j_dydb_euphorixx') > 0 then
            return {echips = card.ability.extra.echips}
        end
	end,
}

return zodiacInfo