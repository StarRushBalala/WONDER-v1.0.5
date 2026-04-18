local zodiacInfo = {
	key = "scorpio",
	set = 'zodiac',
	pos = { x = 2, y = 1 },
	cost = 7,
	atlas = "zodiacs",
    unlock = true,
    config = { extra = { perma_mult = 1, echips = 1.5} },

    loc_vars = function(self, info_queue, card)
        return { vars = { 
            card.ability.extra.perma_mult,
            } 
        }
    end,

    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play then
            context.other_card.ability.perma_mult = context.other_card.ability.perma_mult or 0
            context.other_card.ability.perma_mult = context.other_card.ability.perma_mult + card.ability.extra.perma_mult
            return {
                extra = { message = localize('k_upgrade_ex'), colour = G.C.MULT },
                card = card
            }
        end
        if context.joker_main and #SMODS.find_card('j_dydb_euphorixx') > 0 then
            return {echips = card.ability.extra.echips}
        end
    end,
}

return zodiacInfo