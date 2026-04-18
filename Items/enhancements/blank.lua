local enhancementInfo = {
    key = "blank",
    config = {  },
    pos = {x = 2, y = 4},
    atlas = "tarots",
    no_rank = true,
    no_suit = true,
    always_scores = true,
    replace_base_card = true,

    loc_vars = function(self, info_queue, card)
        return { vars = {  } }
    end,
    calculate = function(self, card, context)
        if context.cardarea == G.play and context.main_scoring then
            return { 
            }
        end
    end,
}

return enhancementInfo