local update_consumable = function(card)
    if card.ability and type(card.ability) == "table" then
        if card.ability.consumeable and card.ability.consumeable.max_highlighted then
            card.ability.consumeable.og_max_highlighted = card.ability.consumeable.og_max_highlighted or card.ability.consumeable.max_highlighted
            card.ability.consumeable.max_highlighted = card.ability.consumeable.og_max_highlighted + G.GAME.max_highlighted_mod
            if card.ability.consumeable.max_highlighted < 1 then card.ability.consumeable.max_highlighted = 1 end
        end
        if card.ability.extra and type(card.ability.extra) == "table" then
            if card.ability.extra.max_highlighted then
                card.ability.extra.og_max_highlighted = card.ability.extra.og_max_highlighted or card.ability.extra.max_highlighted
                card.ability.extra.max_highlighted = card.ability.extra.og_max_highlighted + G.GAME.max_highlighted_mod
                if card.ability.extra.max_highlighted < 1 then card.ability.extra.max_highlighted = 1 end
            end
        end
        if card.ability.max_highlighted then
            card.ability.og_max_highlighted = card.ability.og_max_highlighted or card.ability.max_highlighted
            card.ability.max_highlighted = card.ability.og_max_highlighted + G.GAME.max_highlighted_mod
            if card.ability.max_highlighted < 1 then card.ability.max_highlighted = 1 end
        end
    end
    return card
end

function change_max_highlight(amount) --modifies the max_highlighted_mod variable and updates all existing consumables automatically
    if G.GAME.max_highlighted_mod and to_number(G.GAME.max_highlighted_mod) > 0 then
        G.hand.config.highlighted_limit = G.hand.config.highlighted_limit - G.GAME.max_highlighted_mod
    end
    G.GAME.max_highlighted_mod = (G.GAME.max_highlighted_mod or 0) + amount
    if G.GAME.max_highlighted_mod and to_number(G.GAME.max_highlighted_mod) > 0 then
        G.hand.config.highlighted_limit = G.hand.config.highlighted_limit + G.GAME.max_highlighted_mod
    end
    for _, card in pairs(G.I.CARD) do
        update_consumable(card)
    end
end

local jokerInfo = { 
	key = "megawrath",
    pos = {x = 4, y = 5},
    soul_pos = { x = 4, y = 0 },
	config = {
		extra = {
            selection_limit = 10e10,
			highlight_bonus = 1,
			newcards = 1,
        },
		immutable = {
			L_sold = 0
		}
	},
	rarity = 'dydb_transcendant',
	cost = 10000,
	blueprint_compat = true,
	immutable = false,
	atlas = "IDK",
    pools = { ["dydb_additions"] = true },
    unlock = true,

	loc_vars = function(self, info_queue, card)
		--local big_ass_bonus = card.ability.extra.escore ^ (1 + card.ability.immutable.L_sold)
		return { 
			vars = { 
				card.ability.extra.highlight_bonus, 
				card.ability.extra.highlight_bonus * card.ability.immutable.L_sold
			} 
		}
	end,

	calculate = function(self, card, context)
		if not context.blueprint and not context.retrigger_joker or context.forcetrigger then
			if
				context.first_hand_drawn
				or context.forcetrigger and not G.GAME.draw_full and #G.deck.cards ~= 0
			then
				G.GAME.draw_full = true
				G.E_MANAGER:add_event(Event({
					func = function()
						SMODS.draw_cards(#G.deck.cards)
						G.E_MANAGER:add_event(Event({
							func = function()
								G.GAME.draw_full = nil
								save_run()
								return true
							end,
						}))
						return true
					end,
				}))
			elseif G.hand.config.card_limit < 1 then
				G.hand.config.card_limit = 1
			end
		end

		if context.selling_card and context.card and context.card:gc().rarity == 4 and not context.blueprint and not context.retrigger then
			card.ability.immutable.L_sold = card.ability.immutable.L_sold + 1
			change_max_highlight(card.ability.extra.highlight_bonus)
			return {message = 'Upgraded !', colour = G.C.EDITION}
		end

		--[[
		if context.after and context.cardarea == G.jokers then
			G.E_MANAGER:add_event(Event({func = function() 
				G.GAME.chips = to_big(G.GAME.chips)^card.ability.extra.escore ^ (1 + card.ability.immutable.L_sold) 
				play_sound('dydb_xscore', 1, 0.5)
				G.HUD:get_UIE_by_ID('chip_UI_count'):juice_up(0.4, 0.4)
			return true end}))
			return {message = '^'..card.ability.extra.escore ^ (1 + card.ability.immutable.L_sold)..' Score', colour = G.C.EDITION}
		end]]

        if (context.end_of_round and G.GAME.blind and context.main_eval) then
            for i = 1, math.min(card.ability.extra.newcards, 10) do
                local cards = create_card("Joker", G.jokers, true, nil, nil, nil, nil, 'dydb_megawrath')
                cards.no_forced_edition = true
                cards:set_edition({negative = true})
                cards.no_forced_edition = nil
                cards.ability.eternal = false
                cards.ability.perishable = true
                cards.ability.perish_tally = 4
                cards.sell_cost = 0
                cards:add_to_deck()
                cards:juice_up(0.3, 0.5)
                G.jokers:emplace(cards)
            end
        end

	end,

	add_to_deck = function(self, card, from_debuff)
		card.ability.extra.selection_limit = math.min(math.floor(card.ability.extra.selection_limit), (10e100 + 1))
		SMODS.change_play_limit(card.ability.extra.selection_limit)
		SMODS.change_discard_limit(card.ability.extra.selection_limit)
	end,
	remove_from_deck = function(self, card, from_debuff)
		SMODS.change_play_limit(-1 * card.ability.extra.selection_limit + 1)
		SMODS.change_discard_limit(-1 * card.ability.extra.selection_limit + 1)
		change_max_highlight(-card.ability.immutable.L_sold)
		if not G.GAME.before_play_buffer then
			G.hand:unhighlight_all()
		end
	end,

}

return jokerInfo