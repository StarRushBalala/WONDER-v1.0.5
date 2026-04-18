local jokerInfo = {
    key = "lord",
    pos = {x = 0, y = 5},
    soul_pos = { x = 2, y = 5, extra = { x = 1, y = 5 } },
    rarity = 'dydb_transcendant',
    atlas = "PLH",
    cost = 10000,
    unlock = true,
    blueprint_compat = true,
    pools = { ["dydb_additions"] = true },
    config = { extra = {emult = 1, emult_mod = 0.02, eemult = 2, retriggers = 1} },

    calculate = function(self, card, context)
		if context.cardarea == G.play then 

            if context.individual and context.other_card:is_suit('dydb_Stars') then
                if not context.retrigger and not context.blueprint then
                    card.ability.extra.emult = card.ability.extra.emult + card.ability.extra.emult_mod
                end
            	return {
                    eemult = card.ability.extra.eemult,
                    eechips = card.ability.extra.eemult,
                }
			end

            if context.repetition and context.other_card:is_suit('dydb_Stars') then
                local numb_retrig = (G.jokers and G.jokers.cards and #G.jokers.cards or 0) * card.ability.extra.retriggers
                return {
                    message = 'Again!', colour = G.C.STAR,
                    repetitions = numb_retrig,
                    card = card,
                    G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
                        card:juice_up(.5, .5)
                    return true end }))	
                }
			end
        end
	end,

	loc_vars = function(self, info_queue, card)
		return {
            vars = {
                card.ability.extra.emult, 
                card.ability.extra.emult_mod,
                card.ability.extra.retriggers, 
                (G.jokers and G.jokers.cards and #G.jokers.cards or 0) * card.ability.extra.retriggers,
                card.ability.extra.eemult, 
            }
        }
	end,
}

return jokerInfo