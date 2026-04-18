local jokerInfo = {
    key = "treachery",
    pos = {x = 4, y = 5},
    soul_pos = { x = 2, y = 10 },
    rarity = 'dydb_ascendant',
    atlas = "PLH",
    cost = 1000,
    unlock = true,
    blueprint_compat = true,
    pools = { ["dydb_additions"] = true },
    config = { extra = {xmult = 2, active = "Missing Ingredient : a Wanderer who Lives to see Constellations"} },

    loc_vars = function(self, info_queue, card)
        return {
            vars = {
                card.ability.extra.xmult,
                card.ability.extra.active,
            }
        }
    end,

    calculate = function(self, card, context)
		if context.using_consumeable and context.consumeable then
			if context.consumeable:gc().set == 'Planet' then
				hand_mod_multchips_all('multchips', 0, card.ability.extra.xmult, false, card)		--thx mayhem
            end
		end

        if #SMODS.find_card('j_dydb_euphorixx') > 0 then
            local eval = function()
                return #SMODS.find_card('j_dydb_euphorixx') > 0
            end
            juice_card_until(card, eval, true)		
            card.ability.extra.active = "Ritual is ready to beggin."

            if context.selling_self and not context.blueprint and not context.retrigger then
                G.E_MANAGER:add_event(Event({
                trigger = "after",
                delay = 0.4,
                func = function()
                    play_sound("timpani")
                    local card = create_card("Joker", G.jokers, nil, nil, nil, nil, 'j_dydb_megatreachery', "dydb_treachery")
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
            card.ability.extra.active = "Missing Ingredient : a Wanderer who Lives to see Constellations"
        end
    end,
}

return jokerInfo

