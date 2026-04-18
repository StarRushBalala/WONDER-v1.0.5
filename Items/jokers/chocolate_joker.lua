local jokerInfo = {
    key = "chocolate_joker",
    pos = {x = 2, y = 4},
    rarity = 3,
    atlas = "jokers",
    cost = 9,
    unlock = true,
    blueprint_compat = true,
    config = { extra = {xmult = 1, xmult_mod = 0.2}},
    pools = { ["dydb_additions"] = true, ["jojockers"] = true, ["dydb_packs"] = true },

    loc_vars = function (self, info_queue, card)
        return { vars = { card.ability.extra.xmult, card.ability.extra.xmult_mod } }
    end,
    calculate = function (self, card, context)
        if context.destroy_card and context.cardarea == G.play and context.full_hand then
            if context.destroying_card.base.id == 2 or context.destroying_card.base.id == 3 or context.destroying_card.base.id == 4 then
                card.ability.extra.xmult = card.ability.extra.xmult + card.ability.extra.xmult_mod
                return{remove = true, message = 'Upgraded !'}
            end
        end
        if context.joker_main then
            return {xchips = card.ability.extra.xmult}
        end
    end,
}

return jokerInfo