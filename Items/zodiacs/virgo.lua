local zodiacInfo = {
	key = "virgo",
	set = 'zodiac',
	config = {
		extra = {
			dollars = 6,
			echips = 1.5
        }
	},
	pos = { x = 0, y = 1 },
	cost = 7,
	atlas = "zodiacs",
    unlock = true,

	loc_vars = function(self, info_queue, card)
		return {vars = {card.ability.extra.dollars}}
	end,

	calculate = function(self, card, context)
		local foak = false
		if context.poker_hands and next(context.poker_hands["Full House"]) then		--check if hand is foak
			foak = true
		end
		if context.before and foak then
            return {dollars = card.ability.extra.dollars}
        end
        if context.joker_main and #SMODS.find_card('j_dydb_euphorixx') > 0 then
            return {echips = card.ability.extra.echips}
        end
	end,
}

return zodiacInfo