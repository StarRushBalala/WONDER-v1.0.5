local jokerInfo = {
    key = "knife_of_determination",
    pos = {x = 4, y = 5},
    soul_pos = { x = 6, y = 8, extra = { x = 5, y = 8 } },
    rarity = 'dydb_ascendant',
    atlas = "PLH",
    cost = 200,
    unlock = true,
    blueprint_compat = false,
    pools = { ["dydb_additions"] = true },
    config = { extra = {emult = 1, emult_mod = 0.02} },

	loc_vars = function(self, info_queue, card)
		return {vars = {card.ability.extra.emult, card.ability.extra.emult_mod}}
	end,
    calculate = function(self, card, context)
        if (context.discard and not context.blueprint and not context.retrigger) then
            play_sound('tarot1', 2, 0.5)
            for _, card in ipairs(context.full_hand) do
                G.E_MANAGER:add_event(Event({
                    func = function()
                        card.T.r = -0.2
                        card:juice_up(0.3, 0.4)
                        card.states.drag.is = true
                        card.children.center.pinch.x = true
                        G.E_MANAGER:add_event(Event({
                            trigger = 'after',
                            delay = 0.3,
                            blockable = false,
                            func = function()
                                card:remove()
                                return true
                            end
                        }))
                        return true
                    end
                }))
            end
            card.ability.extra.emult = card.ability.extra.emult + card.ability.extra.emult_mod 
            return {
                remove = true,
            }
        end

        if context.joker_main and (card.ability.extra.emult > 1) then
            return {emult = card.ability.extra.emult}
        end
    end,
}

return jokerInfo