local zodiacInfo = {
	key = "cancer",
	set = 'zodiac',
	config = { extra = { Xmultchips = 1.2, echips = 1.5 } },
	pos = { x = 0, y = 0 },
	cost = 7,
	atlas = "zodiacs",
    unlock = true,

	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.Xmultchips } }
	end,
	calculate = function(self, card, context)
		local foak = false
		if context.poker_hands and next(context.poker_hands["Flush House"]) then		--check if hand is foak
			foak = true
		end
		if context.before and foak then
            hand_mod_multchips_all('multchips', 0, card.ability.extra.Xmultchips, false, card)		--thx mayhem
        end
        if context.joker_main and #SMODS.find_card('j_dydb_euphorixx') > 0 then
            return {echips = card.ability.extra.echips}
        end
	end,
}

return zodiacInfo