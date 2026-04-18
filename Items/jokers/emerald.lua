local jokerInfo = {
    key = "emerald",
    pos = {x = 1, y = 6},
    atlas = "jokers",
    rarity = 3,
    cost = 7,
    unlocked = true,
    blueprint_compat = true,
    pools = { ["dydb_additions"] = true, ["dydb_packs"] = true},
    config = { extra = { dollar = 1, hands = 1}, immutable = {hands_max = 100} },
	
	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.dollar, card.ability.extra.hands, card.ability.extra.hands_max} }
	end,

	calculate = function(self, card, context)
		if context.cardarea == G.play and context.individual then
			return {
				ease_dollars(card.ability.extra.dollar),
				message = '+'..card.ability.extra.dollar..'$',
				colour = G.C.MONEY,
			}
		end
	end,

    add_to_deck = function(self, card, from_debuff)
        ease_hands_played(
			math.max(-card.ability.immutable.hands_max, -card.ability.extra.hands)
		)
		return {
			message = "-"..card.ability.extra.hands,
			colour = G.C.CHIPS
		}
    end,
    remove_from_deck = function(self, card, from_debuff)
        ease_hands_played(
			math.min(card.ability.immutable.hands_max, card.ability.extra.hands)
		)
		return {
			message = "+"..card.ability.extra.hands,
			colour = G.C.CHIPS
		}
    end
}

return jokerInfo