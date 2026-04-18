local jokerInfo = {
    key = "diamond",
    pos = {x = 2, y = 6},
    atlas = "jokers",
    rarity = 3,
    cost = 9,
    unlocked = true,
    blueprint_compat = true,
    pools = { ["dydb_additions"] = true, ["dydb_packs"] = true},
    config = { extra = { dollar = 10, odds = 5} },
	
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.dollar, card.ability.extra.odds, (G.GAME.probabilities.normal or 1)} }
	end,

	calculate = function(self, card, context)
		if 
			context.cardarea == G.play 
			and context.individual 
			and context.other_card:is_suit('Diamonds') 
			and pseudorandom('dydb_diamond') < (G.GAME.probabilities.normal or 1) / card.ability.extra.odds
		then
			return {
				ease_dollars(card.ability.extra.dollar),
				message = '+'..card.ability.extra.dollar..'$',
				colour = G.C.MONEY,
			}
		end
	end
}

return jokerInfo