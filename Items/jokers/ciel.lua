local jokerInfo = {
    key = "ciel",
    pos = {x = 0, y = 9},
    soul_pos = { x = 9, y = 8, extra = { x = 2, y = 8 } },
    rarity = 'dydb_epic',
    atlas = "PLH",
    cost = 12,
    unlock = true,
    blueprint_compat = true,
    pools = { ["dydb_additions"] = true, ["buddies"] = true },
    config = { extra = { emult = 1.15, retriggers = 1} },

  	loc_vars = function(self, info_queue, card)
    	return {
      		vars = {
        		card.ability.extra.emult,
                card.ability.extra.retriggers,
      		}
    	}
  	end,
	calculate = function(self, card, context)
        if context.cardarea == G.play then 

            if context.individual and context.other_card:is_suit('dydb_Stars') then
            	return {
                    emult = lenient_bignum(card.ability.extra.emult),
                    echips = lenient_bignum(card.ability.extra.emult)
                }
			end

            if context.repetition and context.other_card:is_suit('dydb_Stars') then
                return {
                    message = 'Again!', colour = G.C.STAR,
                    repetitions = card.ability.extra.retriggers,
                    card = card,
                    G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
                        card:juice_up(.5, .5)
                    return true end }))	
                }
			end
        end

        if #SMODS.find_card('j_dydb_governor') > 0 then
            card:start_dissolve({ HEX("57ecab") }, nil, 0.1)
        end

    end,

}

return jokerInfo