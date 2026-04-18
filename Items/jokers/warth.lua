local jokerInfo = { 
	key = "wrath",
    pos = {x = 4, y = 5},
    soul_pos = { x = 1, y = 10, extra = { x = 0, y = 10 } },
	config = {
		extra = {
            selection_limit = 10e10,
			active = "Missing Ingredient : a Legendary Myth teller",
        }
	},
	rarity = 'dydb_ascendant',
	cost = 9,
	blueprint_compat = true,
	immutable = true,
	atlas = "PLH",
    pools = { ["dydb_additions"] = true },
    unlock = true,

	loc_vars = function(self, info_queue, card)
		return { vars = { card.ability.extra.selection_limit, card.ability.extra.active } }
	end,

	calculate = function(self, card, context)
		if #SMODS.find_card('j_dydb_yotam') > 0 then
            local eval = function()
                return #SMODS.find_card('j_dydb_yotam') > 0 
            end
            juice_card_until(card, eval, true)
			card.ability.extra.active = "Ritual is ready to beggin."

			if context.selling_self and not context.blueprint and not context.retrigger then
				G.E_MANAGER:add_event(Event({
				trigger = "after",
				delay = 0.4,
				func = function()
					play_sound("timpani")
					local card = create_card("Joker", G.jokers, nil, nil, nil, nil, 'j_dydb_megawrath', "dydb_wrath")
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
			card.ability.extra.active = "Missing Ingredient : a Legendary Myth teller"
		end
	end,

	add_to_deck = function(self, card, from_debuff)
		SMODS.change_play_limit(card.ability.extra.selection_limit)
		SMODS.change_discard_limit(card.ability.extra.selection_limit)
	end,
	remove_from_deck = function(self, card, from_debuff)
		SMODS.change_play_limit(-1 * card.ability.extra.selection_limit + 1)
		SMODS.change_discard_limit(-1 * card.ability.extra.selection_limit + 1)
		if not G.GAME.before_play_buffer then
			G.hand:unhighlight_all()
		end
	end,

}

return jokerInfo