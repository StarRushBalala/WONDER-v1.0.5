local jokerInfo = {
    key = "though_puzzle",
    pos = {x = 6, y = 6},
    atlas = "jokers",
    rarity = 1,
    cost = 5,
    unlocked = true,
    blueprint_compat = false,
    pools = { ["dydb_additions"] = true, ["dydb_packs"] = true},
    config = { extra = { dollar = 2} },
	
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.dollar } }
	end,

	calculate = function(self, card, context)
		if context.before and context.cardarea == G.play then
			return {
				ease_dollars(card.ability.extra.dollar),
				message = '+'..card.ability.extra.dollar..'$',
				colour = G.C.MONEY,
			}
		end
	end
}

return jokerInfo