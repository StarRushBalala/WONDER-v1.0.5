local jokerInfo = {
    key = "amethyst",
    pos = {x = 0, y = 6},
    atlas = "jokers",
    rarity = 2,
    cost = 6,
    unlocked = true,
    blueprint_compat = true,
    pools = { ["dydb_additions"] = true, ["dydb_packs"] = true},
    config = { extra = { dollar = 3} },
	
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.dollar } }
	end,

	calculate = function(self, card, context)
		if 
			context.individual
			and not context.end_of_round
			and context.cardarea == G.hand
			and not context.before
			and not context.after
			and context.other_card.base.id == 14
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