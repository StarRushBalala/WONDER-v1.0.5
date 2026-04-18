local jokerInfo = {
    key = "occult_joker",
    pos = {x = 4, y = 4},
    atlas = "jokers",
    rarity = 3,
    cost = 10,
    unlocked = true,
    blueprint_compat = true,
    pools = { ["dydb_additions"] = true, ["dydb_packs"] = true},
    config = { extra = { xmult = 1, xmult_mod = 0.75} },

    loc_vars = function(self, info_queue, card)
        local spectral_count = G.GAME.consumeable_usage_total and G.GAME.consumeable_usage_total.spectral or 0
        local total_xmult = 1 + (card.ability.extra.xmult_mod * spectral_count)
        return { vars = { card.ability.extra.xmult_mod, total_xmult, spectral_count } }
    end,
    calculate = function(self, card, context)
        if context.using_consumeable and not context.blueprint and context.consumeable.ability.set == "Spectral" then
            return {
                message = localize('k_upgrade_ex'),
                colour = G.C.MULT
            }
        end
        
        if context.joker_main then
            local spectral_count = G.GAME.consumeable_usage_total and G.GAME.consumeable_usage_total.spectral or 0
            local total_xmult = 1 + (card.ability.extra.xmult_mod * spectral_count)
            
            if total_xmult > 1 then
                return {
                    xmult = total_xmult
                }
            end
        end
    end
}

return jokerInfo