local enhancementInfo = {
    key = "blueprint",
    pos = { x = 8, y = 5 },
    atlas = "PLH2",
    always_scores = true,

    loc_vars = function(self, info_queue, card)
        return { vars = { } }
    end,
    calculate = function(self, card, context)

    end,
}

return enhancementInfo