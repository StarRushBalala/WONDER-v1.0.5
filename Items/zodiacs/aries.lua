local zodiacInfo = {
	key = "aries",
	set = 'zodiac',
	config = {
		extra = {
			perma_chips = 0.15,
			echips = 1.5
        }
	},
	pos = { x = 2, y = 2 },
	cost = 7,
	atlas = "zodiacs",
    unlock = true,

	loc_vars = function(self, info_queue, card)
		return {vars = {card.ability.extra.perma_chips}}
	end,

	calculate = function(self, card, context)
		local foak = false
		if context.poker_hands and next(context.poker_hands["Four of a Kind"]) then		--check if hand is foak
			foak = true
		end
		if context.cardarea == G.play and context.individual and foak then				--if yes, add perma bonuses
			context.other_card.ability.perma_x_chips = context.other_card.ability.perma_x_chips or 0
            context.other_card.ability.perma_x_chips = context.other_card.ability.perma_x_chips + card.ability.extra.perma_chips
            return {
                extra = { message = localize('k_upgrade_ex'), colour = G.C.ZODIAC },
                card = card
            }
		end
        if context.joker_main and #SMODS.find_card('j_dydb_euphorixx') > 0 then
            return {echips = card.ability.extra.echips}
        end
	end,
}

return zodiacInfo