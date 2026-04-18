local jokerInfo = {		
    key = "heart_of_lovers",
    pos = {x = 4, y = 5},
    soul_pos = { x = 2, y = 9, extra = { x = 1, y = 9 } },
    atlas = "PLH",
    rarity = 'dydb_ascendant',
    cost = 200,
    unlocked = true,
    blueprint_compat = true,
    pools = { ["dydb_additions"] = true},
	config = { 
        extra = { 
            emult = 2, --commun
            echips = 1.5, -- uncommun
            xmult = 2, -- rare
            mult = 10, -- epic
            xchips = 1.5, -- legendary
            chips = 20, -- ascendant and above
            active = "Missing Ingredient : A Couple whose Love is as Powerfull as Stars."
        }
    },

    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.emult,
                card.ability.extra.echips,
                card.ability.extra.xmult,
                card.ability.extra.xchips,
                card.ability.extra.mult,
                card.ability.extra.chips,
                card.ability.extra.active,
            }, 
        }
    end,
    calculate = function(self, card, context)

        if context.other_joker then
            if context.other_joker.config.center.rarity == 1 and self ~= context.other_joker then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        context.other_joker:juice_up(0.5, 0.5)
                        return true
                    end
                })) 
                return {
                    emult = card.ability.extra.emult
                }

            elseif context.other_joker.config.center.rarity == 2 and self ~= context.other_joker then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        context.other_joker:juice_up(0.5, 0.5)
                        return true
                    end
                })) 
                return {
                    echips = card.ability.extra.echips
                }

            elseif context.other_joker.config.center.rarity == 3 and self ~= context.other_joker then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        context.other_joker:juice_up(0.5, 0.5)
                        return true
                    end
                })) 
                return {
                    xmult = card.ability.extra.xmult
                }

            elseif context.other_joker.config.center.rarity == 4 and self ~= context.other_joker then 
                G.E_MANAGER:add_event(Event({
                    func = function()
                        context.other_joker:juice_up(0.5, 0.5)
                        return true
                    end
                })) 
                return {
                    xmult = card.ability.extra.xmult
                }

            elseif context.other_joker.config.center.rarity == 'dydb_epic' and self ~= context.other_joker then
                G.E_MANAGER:add_event(Event({
                    func = function()
                        context.other_joker:juice_up(0.5, 0.5)
                        return true
                    end
                })) 
                return {
                    mult = card.ability.extra.mult
                }

            else 
                G.E_MANAGER:add_event(Event({
                    func = function()
                        context.other_joker:juice_up(0.5, 0.5)
                        return true
                    end
                })) 
                return {
                    chips = card.ability.extra.chips
                }
            end
        end

		if #SMODS.find_card('j_dydb_starrush') > 0 and #SMODS.find_card('j_dydb_ciel') > 0 then
            local eval = function()
                return (#SMODS.find_card('j_dydb_starrush') > 0), (#SMODS.find_card('j_dydb_ciel') > 0)
            end
            juice_card_until(card, eval, true)
			card.ability.extra.active = "Ritual is ready to beggin."

			if context.selling_self then
				G.E_MANAGER:add_event(Event({
				trigger = "after",
				delay = 0.4,
				func = function()
					play_sound("timpani")
					local card = create_card("Joker", G.jokers, nil, nil, nil, nil, 'j_dydb_lord', "dydb_heart_of_lovers")
					card:add_to_deck()
					G.jokers:emplace(card)
					card:juice_up(0.3, 0.5)
					return true
				end,
			}))
			delay(0.6)
			debuff = true
			end
		else
			card.ability.extra.active = "Missing Ingredient : A Couple whose Love is as Powerfull as Stars."
		end

    end,
}

return jokerInfo