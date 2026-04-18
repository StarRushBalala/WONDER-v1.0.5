local jokerInfo = {
    key = "dark_joker",
    pos = {x = 8, y = 4},
    rarity = 2,
    atlas = "jokers",
    cost = 9,
    unlock = true,
    blueprint_compat = true,
    config = { extra = {xchips = 0, xchips_mod = 3}},
    pools = { ["dydb_additions"] = true, ["dydb_packs"] = true},

    loc_vars = function (self, info_queue, card)
        return { vars = { card.ability.extra.xchips, card.ability.extra.xchips_mod } }
    end,
    calculate = function (self, card, context)
        if context.destroy_card and context.cardarea == G.play then
            if context.destroying_card:is_suit('Clubs') or context.destroying_card:is_suit('Spades') then
                card.ability.extra.xchips = card.ability.extra.xchips + card.ability.extra.xchips_mod
                return{remove = true, message = 'Upgraded !'}
            end
        end
        if context.joker_main then
            return {mult = card.ability.extra.xchips}
        end
    end,
}

return jokerInfo