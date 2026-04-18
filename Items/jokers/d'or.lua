local jokerInfo = {
    key = "dor",
    pos = {x = 2, y = 13},
    soul_pos = {x = 2, y = 14},
    rarity = 4,
    atlas = "jokers",
    cost = 20,
    unlock = true,
    blueprint_compat = true,
    config = { extra = {xchips = 2}},
    pools = { ["dydb_additions"] = true },

    loc_vars = function(self, info_queue, card)
        info_queue[#info_queue + 1] = G.P_CENTERS.m_gold
        return { vars = { card.ability.extra.xchips } }
    end,
    calculate = function(self, card, context)
        if context.individual and context.cardarea == G.hand and not context.end_of_round and
           context.other_card and SMODS.has_enhancement(context.other_card, 'm_gold') then
            return {
                xmult = card.ability.extra.xchips,
            }
        end
    end,
}

return jokerInfo