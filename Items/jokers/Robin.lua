local jokerInfo = {
    key = "robin",
    pos = {x = 2, y = 1},
    soul_pos = { x = 5, y = 3},
    rarity = 'dydb_epic',
    atlas = "PLH",
    cost = 15,
    blueprint_compat = true,
    pools = { ["dydb_additions"] = true, ["buddies"] = true},
    tags = { buddies = true},
	config = { 
        extra = { 
            mult = 7,
            chips = 50,
            dollars = 1,
            xmult = 1.5,
            odds = 2,
        }
    },
    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_stone
		return {
			vars = {
                card.ability.extra.mult,
                card.ability.extra.chips,
                card.ability.extra.dollars,
                card.ability.extra.xmult,
                card.ability.extra.odds,
                (G.GAME.probabilities.normal or 1),
			},
		}
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.play and
        context.other_card and SMODS.has_enhancement(context.other_card, 'm_stone') then
            if pseudorandom('dydb_wheathered_mask') < (G.GAME.probabilities.normal or 1) / card.ability.extra.odds then
                return {
                    chips = card.ability.extra.chips,
                    mult = card.ability.extra.mult,
                    dollars = card.ability.extra.dollars,
                    xmult = card.ability.extra.xmult,
                }
            else 
                return {
                    chips = card.ability.extra.chips,
                    mult = card.ability.extra.mult,
                    dollars = card.ability.extra.dollars,
                }
            end
        end

        if context.repetition and context.cardarea == G.play and context.other_card and SMODS.has_enhancement(context.other_card, 'm_stone') then
            return {
                message = 'Again!',
                repetitions = 1,
                card = card,
                G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
                    card:juice_up(.5, .5)
                return true end }))	
            }
        end

        if context.discard and context.other_card and not context.repetition and SMODS.has_enhancement(context.other_card, 'm_stone') then
            local used_card = copier or card
            for i = 1, math.min(1, G.consumeables.config.card_limit - #G.consumeables.cards) do
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.4,
                    func = function()
                        play_sound('timpani')
                        SMODS.add_card({ set = 'Tarot', })                            
                        used_card:juice_up(0.3, 0.5)
                        return true
                    end
                }))
            end
            delay(0.6)
            if created_consumable then
                card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = localize('k_plus_consumable'), colour = G.C.PURPLE})
            end
            return {message = "+ Consumable", colour = G.C.PURPLE}
        end

        if context.end_of_round and context.cardarea == G.hand and not context.repetition and context.other_card and SMODS.has_enhancement(context.other_card, 'm_stone') then
            local used_card = copier or card
            for i = 1, math.min(1, G.consumeables.config.card_limit - #G.consumeables.cards) do
                G.E_MANAGER:add_event(Event({
                    trigger = 'after',
                    delay = 0.4,
                    func = function()
                        play_sound('timpani')
                        SMODS.add_card({ set = 'Planet', })                            
                        used_card:juice_up(0.3, 0.5)
                        return true
                    end
                }))
            end
            delay(0.6)
            if created_consumable then
                card_eval_status_text(context.blueprint_card or card, 'extra', nil, nil, nil, {message = localize('k_plus_consumable'), colour = G.C.CHIPS})
            end
            return {message = "+ Consumable", colour = G.C.CHIPS}
        end

    end,

    in_pool = function(self)
        for _, c in ipairs(G.playing_cards or {}) do
            if SMODS.has_enhancement(c, 'm_stone') then
                return true
            end
        end
        return false
    end,
}

return jokerInfo
