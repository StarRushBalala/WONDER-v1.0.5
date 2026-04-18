local jokerInfo = {								-- yeah ofc i stole this code why do you ask // like i have some kind of knowledge lmao
    key = "teeth_of_the_beast",
    pos = {x = 4, y = 5},
    soul_pos = { x = 7, y = 9, extra = { x = 6, y = 9 } },
    atlas = "PLH",
    rarity = 'dydb_ascendant',
    cost = 200,
    unlocked = true,
    blueprint_compat = false,
    pools = { ["dydb_additions"] = true},
	config = { extra = { active = "Missing Ingredient : a Optimistic Humorist" }},

    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.active
            }
        }
    end,

    calculate = function(self, card, context)
		if (context.jen_adding_card or context.buying_card) and not context.blueprint and not (context.card or {}).edition and (context.card or {}) ~= card then
            if not context.card.about_to_turn_negative_from_gluttony then -- context.card.ability.set == 'Joker' then
				context.card.about_to_turn_negative_from_gluttony = true
				G.E_MANAGER:add_event(Event({
					func = function()
						context.card.about_to_turn_negative_from_gluttony = nil
						context.card:set_edition({negative = true}, true)
						return true
					end
				}))
			end
		end 

	if #SMODS.find_card('j_dydb_stolas') > 0 then
		local eval = function()
			return #SMODS.find_card('j_dydb_stolas') > 0
	    end
		juice_card_until(card, eval, true)		
		card.ability.extra.active = "Ritual is ready to beggin."

		if context.selling_self and not context.blueprint and not context.retrigger then
			G.E_MANAGER:add_event(Event({
			trigger = "after",
			delay = 0.4,
			func = function()
				play_sound("timpani")
				local card = create_card("Joker", G.jokers, nil, nil, nil, nil, 'j_dydb_megagluttony', "dydb_teeth_of_the_beast")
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
		card.ability.extra.active = "Missing Ingredient : a Optimistic Humorist"
	end
	end

}

return jokerInfo