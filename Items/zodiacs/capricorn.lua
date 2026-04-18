local zodiacInfo = {
	key = "capricorn",
	set = 'zodiac',
	config = {
		extra = {
			retriggers = 2,
			echips = 1.5
        }
	},
	pos = { x = 1, y = 1 },
	cost = 7,
	atlas = "zodiacs",
    unlock = true,

	loc_vars = function(self, info_queue, card)
		return {vars = {card.ability.extra.retriggers}}
	end,

	calculate = function(self, card, context)
		local foak = false
		if context.poker_hands and next(context.poker_hands["Straight"]) then		--check if hand is foak
			foak = true
		end
		if context.repetition and context.cardarea == G.play and context.other_card and foak then
            return {
                message = 'Again!', colour = G.C.ZODIAC,
                repetitions = card.ability.extra.retriggers,
                card = card,
                G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
                    card:juice_up(.5, .5)
                return true end }))	
            }
		end
        if context.joker_main and #SMODS.find_card('j_dydb_euphorixx') > 0 then
            return {echips = card.ability.extra.echips}
        end
	end,
}

return zodiacInfo