local enhancementInfo = {
    key = "sand",
    config = { mult = 10 },
    pos = {x = 3, y = 4},
    atlas = "tarots",
    no_rank = true,
    no_suit = true,
    always_scores = true,
    replace_base_card = true,

    loc_vars = function(self, info_queue, card)
        return { vars = { card.ability.mult } }
    end,
    calculate = function(self, card, context)
        if context.cardarea == G.play and context.main_scoring then
            return { 
                --mult = card.ability.mult,
            }
        end
    end,
}

return enhancementInfo