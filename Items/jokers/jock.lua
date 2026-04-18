local jokerInfo = {
    key = "jock",
    pos = {x = 0, y = 4},
    atlas = "jokers",
    rarity = 3,
    cost = 10,
    unlocked = true,
    blueprint_compat = true,
    pools = { ["dydb_additions"] = true, ["dydb_packs"] = true},
    config = { extra = { xchips = 1, xchips_mod = 0.1} },

    loc_vars = function(self, info_queue, card)
        return { 
            vars = { 
                card.ability.extra.xchips,
                card.ability.extra.xchips_mod,
            } 
        }
    end,

    calculate = function(self, card, context)
        if context.individual and context.cardarea == "unscored" then
            card.ability.extra.xchips = card.ability.extra.xchips + card.ability.extra.xchips_mod
            return {message = "Upgraded !"}
        end
        if context.joker_main then
            return {xmult = card.ability.extra.xchips}
        end
    end,
}

return jokerInfo