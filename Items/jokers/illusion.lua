local jokerInfo = {								-- yeah ofc i stole this code why do you ask // like i have some kind of knowledge lmao
    key = "illusion",
    pos = {x = 4, y = 5},
    soul_pos = { x = 9, y = 9, extra = { x = 8, y = 9 } },
    atlas = "PLH",
    rarity = 'dydb_ascendant',
    cost = 200,
    unlocked = true,
    blueprint_compat = false,
    pools = { ["dydb_additions"] = true},
	config = { extra = { h_size = 2, active = "For instance, cannot fuse" }},

    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.h_size,
                card.ability.extra.active,
            }
        }
    end,

    add_to_deck = function(self, card, from_debuff)
        G.hand:change_size(card.ability.extra.h_size)
    end,
    remove_from_deck = function(self, card, from_debuff)
        G.hand:change_size(-card.ability.extra.h_size)
    end
}

--now im just a theif ngl
function not_wallet_end_of_round(context, cards, wallet)
    for _, card in ipairs(cards) do
        card.wallet = wallet
        local reps = {1}
        local j = 1
        while j <= #reps do
            percent = (1-0.999)/(#context.cardarea.cards-0.998) + (j-1)*0.1
            if reps[j] ~= 1 then
                local _, eff = next(reps[j])
                SMODS.calculate_effect(eff, eff.card)
                percent = percent + 0.08
            end
            
            context.playing_card_end_of_round = true
            --calculate the hand effects
            local effects = {eval_card(card, context)}
            SMODS.calculate_quantum_enhancements(card, effects, context)
    
            context.playing_card_end_of_round = nil
            context.individual = true
            context.other_card = card
            -- context.end_of_round individual calculations
            
            SMODS.calculate_card_areas('jokers', context, effects, { main_scoring = true })
            SMODS.calculate_card_areas('individual', context, effects, { main_scoring = true })
            local flags = SMODS.trigger_effects(effects, card)

            context.individual = nil
            context.repetition = true
            context.card_effects = effects
            if reps[j] == 1 then
                SMODS.calculate_repetitions(card, context, reps)
            end
    
            context.repetition = nil
            context.card_effects = nil
            context.other_card = nil
            j = j + (flags.calculated and 1 or #reps)
        end
    end

	--[[if #SMODS.find_card('j_dydb_stolas') > 0 then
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
				local card = create_card("Joker", G.jokers, nil, nil, nil, nil, 'j_dydb_megafraud', "dydb_illusion")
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
	end]]
end

local ortalab_trigger_effects = SMODS.calculate_effect
SMODS.calculate_effect = function(effect, scored_card, from_edition, pre_jokers)
    if scored_card and scored_card.wallet then
        local wallet = scored_card.wallet
        scored_card.wallet = nil
        if table.size(effect) > 0 then SMODS.calculate_effect({message = nil, colour = G.C.ATTENTION, juice_card = illusion, message_card = scored_card}, scored_card) end
    end
    return ortalab_trigger_effects(effect, scored_card, from_edition, pre_jokers)
end

return jokerInfo