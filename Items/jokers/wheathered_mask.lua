local jokerInfo = {
	key = "wheathered_mask",
	pos = { x = 4, y = 5 },
	soul_pos = { x = 5, y = 5 },
	config = { extra = {  
        money = 2,
		money_mod = 0.1,
		active = "Missing Ingredient : a Lunatic Politician",
	} },
	pools = { ["dydb_additions"] = true },
	rarity = "dydb_ascendant",
	cost = 10,
	blueprint_compat = true,

	loc_vars = function(self, info_queue, card)
		return {
			vars = {
				card.ability.extra.active,
				card.ability.extra.money,
				card.ability.extra.money_mod
			}
		}
	end,
	atlas = "PLH",
	calculate = function(self, card, context)
		if context.cardarea == G.play and context.individual then
			if (context.other_card.base.id == 13 or context.other_card.base.id == 12 or context.other_card.base.id == 11) then
				local base_money = number_format(G.GAME.dollars)
				ease_dollars((G.GAME.dollars * card.ability.extra.money) - base_money)
				return {
					message = 'X'..card.ability.extra.money..'$',
					colour = G.C.MONEY
				}
			else 
				card.ability.extra.money = card.ability.extra.money + card.ability.extra.money_mod
				return {
					message = 'Upgraded !', colour = G.C.MONEY
				}
			end
		end

		if #SMODS.find_card('j_dydb_theotime') > 0 then
            local eval = function()
                return (#SMODS.find_card('j_dydb_theotime') > 0) or (#SMODS.find_card('j_dydb_wheathered_mask') > 0)
            end
            juice_card_until(card, eval, true)
			card.ability.extra.active = "Ritual is ready to beggin."

			if context.selling_self and not context.blueprint and not context.retrigger then
				G.E_MANAGER:add_event(Event({
				trigger = "after",
				delay = 0.4,
				func = function()
					play_sound("timpani")
					local card = create_card("Joker", G.jokers, nil, nil, nil, nil, 'j_dydb_midas', "dydb_wheathered_mask")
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
			card.ability.extra.active = "Missing Ingredient : a lunatic politician"
		end

	end,
}

return jokerInfo