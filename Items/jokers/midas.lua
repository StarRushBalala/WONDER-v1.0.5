function Card:gc()
	return (self.config or {}).center or {}
end

local jokerInfo = {
    key = "midas",
    pos = {x = 0, y = 5},
    soul_pos = { x = 4, y = 0 },
    rarity = 'dydb_transcendant',
    atlas = "IDK",
    cost = 1000,
    unlock = true,
    blueprint_compat = true,
    pools = { ["dydb_additions"] = true },
    config = { 
        extra = {
            retriggers = 0, 
            retriggers_mod = 1, 
            hypermoney = 2, 
            power = 0
        }, 
        immutable = {
            retrigger_max = 400
        } 
    },
	loc_vars = function(self, info_queue, card)
		return {
            vars = {
                card.ability.extra.retriggers, 
                card.ability.extra.retriggers_mod, 
                card.ability.extra.hypermoney,
                card.ability.extra.power,
                1 + ((card.ability.extra.hypermoney * 0.1) * card.ability.extra.power)
            }
        }
	end,
    calculate = function(self, card, context)
		if not context.blueprint_card and not context.retrigger_joker then
            local canuse 

            if context.setting_blind then
                canuse = true
            end

			if context.retrigger_joker_check and not (context.other_card.ability and context.other_card.ability.key == "midas")  and (card.ability.extra.retriggers > 0) then
				return {
					message = 'Again !', colour = G.C.DARK_EDITION,
					repetitions = math.min(card.ability.extra.retriggers, card.ability.immutable.retrigger_max),
					card = card
				}
            end

			if context.cardarea == G.play and context.individual and context.other_card.base.id == 13 then
                card.ability.extra.power = card.ability.extra.power + 1
                card.ability.extra.retriggers = card.ability.extra.retriggers + math.min(card.ability.extra.retriggers_mod, card.ability.immutable.retrigger_max)
				return {
                    message = '+1 Retrigger', 
                    colour = G.C.DARK_EDITION,
                }
            end

        end

        if context.end_of_round and canuse then
			local base_money = number_format(G.GAME.dollars)
            ease_dollars((G.GAME.dollars ^ (1 + (0.1 * card.ability.extra.power)))) -- base_money)
            --play_sound(smh)
            canuse = false
            card.ability.extra.power = 0
        end
	end,
}

return jokerInfo