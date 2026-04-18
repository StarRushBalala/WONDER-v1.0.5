--[[SMODS.Consumable:take_ownership('wheel_of_fortune', {
    loc_vars = function(self, info_queue)
        info_queue[#info_queue+1] = G.P_CENTERS.e_foil
        info_queue[#info_queue+1] = G.P_CENTERS.e_holo
        info_queue[#info_queue+1] = G.P_CENTERS.e_polychrome
        --info_queue[#info_queue+1] = G.P_CENTERS.e_losted_quantum
        --info_queue[#info_queue+1] = G.P_CENTERS.e_losted_glitched

        local vars = G.GAME and G.GAME.probabilities.normal and 
                    {G.GAME.probabilities.normal, self.config.extra} or {1, self.config.extra}
        return {key = 'c_dydb_wheel_of_fortune', vars = vars}
    end
})

SMODS.Consumable:take_ownership('aura', {
    loc_vars = function(self, info_queue)
        info_queue[#info_queue+1] = G.P_CENTERS.e_foil
        info_queue[#info_queue+1] = G.P_CENTERS.e_holo
        info_queue[#info_queue+1] = G.P_CENTERS.e_polychrome
        return {key = 'c_dydb_aura'}
    end
})]]

SMODS.Edition:take_ownership('negative', {
    get_weight = function(self)
        return ((G.GAME.negative_rate or 1) - 1) * self.weight + (G.GAME.negative_rate or 1) * self.weight
    end,
})

local can_use = true
SMODS.Joker:take_ownership("yorick", {
	atlas = "jokers",
    name = "Yoah",
	pos = { x = 3, y = 13 },
    soul_pos = {x = 3, y = 14},
    config = {
        extra = {
            xmult = 1,
            xmult_mod = 1,
            discarded_cards = 0,
            discarded_cards_needed = 23
        }
    },
	rarity = 4,
	cost = 10,
	blueprint_compat = true,
	loc_vars = function(self, info_queue, card)
		return { 
            vars = { 
                card.ability.extra.xmult_mod,
                card.ability.extra.discarded_cards_needed,
                card.ability.extra.discarded_cards,
                card.ability.extra.xmult,
            }
        }
	end,
    calculate = function(self, card, context)
        
        if context.pre_discard and not context.blueprint and not context.retrigger then
            can_use = true
        end

        if context.discard and not context.blueprint and not context.retrigger then
            if can_use then
                card.ability.extra.discarded_cards = card.ability.extra.discarded_cards + #context.full_hand
                can_use = false
            end

            if card.ability.extra.discarded_cards > 22 then
                card.ability.extra.discarded_cards = 0
                card.ability.extra.xmult = card.ability.extra.xmult + card.ability.extra.xmult_mod
                return {message = 'Upgraded !'}
            end
        end
    end,
})

--[[
1 == 1
2 == 4
3 == 9
4 == 16
]]