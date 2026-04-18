local jokerInfo = {
	key = "prototype",
	pos = { x = 4, y = 5 },
	soul_pos = { x = 5, y = 5 },
	config = { extra = { 

	} },
	pools = { ["dydb_additions"] = true, ["dydb_packs"] = true },
	rarity = "dydb_ascendant",
	cost = 10,
	blueprint_compat = true,

    loc_vars = function(self, info_queue, card)
        if card.area and card.area == G.jokers then
            local other_joker
            for i = 1, #G.jokers.cards do
                if G.jokers.cards[i] == card then other_joker = G.jokers.cards[i - 1] end
            end
            local compatible = other_joker and other_joker ~= card and other_joker.config.center.blueprint_compat
            
            local vars = { G.GAME and G.GAME.probabilities.normal or 1}
            return { vars = vars, main_end = main_end }
        end
        return { vars = { G.GAME and G.GAME.probabilities.normal or 1} }
    end,
    calculate = function(self, card, context)
        -- Safety check - only work during actual gameplay
        if not G.GAME or not G.jokers or not context then
            return nil
        end
        
        local other_joker = nil
        for i = #G.jokers.cards, 1, -1 do
            if G.jokers.cards[i] ~= card then
                other_joker = G.jokers.cards[i]
                break
            end
        end

        return SMODS.blueprint_effect(card, other_joker, context)
    end
}

return jokerInfo