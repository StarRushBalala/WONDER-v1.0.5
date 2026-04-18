local zodiacInfo = {
	key = "aquarius",
	set = 'zodiac',
	config = {
		extra = {
            echips = 1.5
        }
	},
	pos = { x = 1, y = 2 },
	cost = 7,
	atlas = "zodiacs",
    unlock = true,

	loc_vars = function(self, info_queue, center)
	end,

	calculate = function(self, card, context)
		local foak = false
		if context.poker_hands and next(context.poker_hands["Two Pair"]) then		--check if hand is foak
			foak = true
		end

        if context.before and foak then
            local hand = context.full_hand or context.scoring_hand
            local c1 = hand[1]
			local c2 = hand[2]
            local c3 = hand[#context.scoring_hand - 1]
            local c4 = hand[#context.scoring_hand]

            assert(SMODS.change_base(c3, c1.base.suit, c1.base.value))
            assert(SMODS.change_base(c4, c2.base.suit, c2.base.value))

            return {
                message = "Changed !",
                colour = G.C.ZODIAC,
            }
        end

        if context.joker_main and #SMODS.find_card('j_dydb_euphorixx') > 0 then
            return {echips = card.ability.extra.echips}
        end
	end,
}

return zodiacInfo