local zodiacInfo = {
	key = "gemini",
	set = 'zodiac',
	config = {
		extra = {
			odds = 4,
			echips = 1.5
        }
	},
	pos = { x = 3, y = 0 },
	cost = 7,
	atlas = "zodiacs",
    unlock = true,

	loc_vars = function(self, info_queue, card)
		return {
			vars = {
			}
		}
	end,

	calculate = function(self, card, context)
		local foak = false
		if context.poker_hands and next(context.poker_hands["Pair"]) then		--check if hand is foak
			foak = true
		end

		if context.destroy_card and context.cardarea == G.play and context.full_hand and foak then
			local hand = context.full_hand or context.scoring_hand
			local c1 = hand[1]
			local c2 = hand[2]
			if c1.base.suit == c2.base.suit then
				return {}
			else
				return {remove = true, message = 'Removed !', colour = G.C.ZODIAC}
			end
		end
        if context.joker_main and #SMODS.find_card('j_dydb_euphorixx') > 0 then
            return {echips = card.ability.extra.echips}
        end
	end,
}

return zodiacInfo
