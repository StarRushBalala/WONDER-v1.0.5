local jokerInfo = {								-- yeah ofc i stole this code why do you ask // like i have some kind of knowledge lmao
    key = "megagluttony",
    pos = {x = 0, y = 5},
    soul_pos = { x = 4, y = 0 },
    atlas = "IDK",
    rarity = 'dydb_transcendant',
    cost = 1000,
    unlocked = true,
    blueprint_compat = true,
    immutable = true,
    pools = { ["dydb_additions"] = true},
	config = { extra = {num_copies = 2 }, immutable = {copies_max = 40}},

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = { key = "e_negative_consumable", set = "Edition", config = { extra = 1 } }
        return {
            vars = {
                card.ability.extra.num_copies,
                card.ability.immutable.copies_max,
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

        --if it works it works

        if context.ending_shop then --and not (context.blueprint or context.retrigger_joker_check or context.retrigger_joker) then
            local eligibleCons = {}
			for i = 1, #G.consumeables.cards do
				if 
                    G.consumeables.cards[i].ability.name ~= card.ability.name 
                    and(
                        G.consumeables.cards[i].ability.set == "Tarot"
                        or G.consumeables.cards[i].ability.set == "Spectral"
                        or G.consumeables.cards[i].ability.set == "Planet"
                        or G.consumeables.cards[i].ability.set == "Zodiac"
                        or G.consumeables.cards[i].ability.set == "Purgatorio"
                        or G.consumeables.cards[i].ability.set == "Code"
                    )
                then
					eligibleCons[#eligibleCons + 1] = G.consumeables.cards[i]
				end
			end
            local eligibleJokers = {}
			for i = 1, #G.jokers.cards do
				if G.jokers.cards[i].ability.name ~= card.ability.name and G.jokers.cards[i].ability.set == "Joker" then
					eligibleJokers[#eligibleJokers + 1] = G.jokers.cards[i]
				end
			end

            for i = 1, card.ability.extra.num_copies do
                if (#eligibleCons or 0) > 0 then
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            local card_copy = copy_card(pseudorandom_element(eligibleCons, pseudoseed("dydb_megagluttony")), nil)
                            if Incantation then
                                card_copy:setQty(1)
                            end
                            card_copy:set_edition({ negative = true }, true)
                            card_copy:add_to_deck()
                            G.consumeables:emplace(card_copy)
                            return true
                        end,
                    }))
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            local card_copy = copy_card(pseudorandom_element(eligibleCons, pseudoseed("dydb_megagluttony")), nil)
                            if Incantation then
                                card_copy:setQty(1)
                            end
                            card_copy:set_edition({ negative = true }, true)
                            card_copy:add_to_deck()
                            G.consumeables:emplace(card_copy)
                            return true
                        end,
                    }))
                end
                if (#eligibleJokers or 0) > 0 then
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            local card = copy_card(pseudorandom_element(eligibleJokers, pseudoseed("dydb_megagluttony")), nil)
                            card:set_edition({ negative = true }, true)
                            card:add_to_deck()
                            G.jokers:emplace(card)
                            return true
                        end,
                    }))
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            local card = copy_card(pseudorandom_element(eligibleJokers, pseudoseed("dydb_megagluttony")), nil)
                            card:set_edition({ negative = true }, true)
                            card:add_to_deck()
                            G.jokers:emplace(card)
                            return true
                        end,
                    }))
                end
                return {message = 'Copied !', colour = G.C.EDITION}
            end
        end
	end
}

return jokerInfo