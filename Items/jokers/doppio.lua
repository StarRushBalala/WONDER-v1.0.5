local jokerInfo = {
    key = "doppio",
    pos = {x = 2, y = 15},
    soul_pos = {x = 3, y = 15},
    rarity = 4,
    atlas = "jokers",
    cost = 10,
    unlock = true,
    blueprint_compat = true,
    config = { extra = { odds = 4
    }},
    pools = { ["dydb_additions"] = true},

    loc_vars = function(self, info_queue, card)
        local info_queue_0 = G.P_TAGS["tag_negative"]
        if info_queue_0 then
            info_queue[#info_queue + 1] = info_queue_0
        end
        return {vars = {
            (G.GAME.probabilities.normal or 1), 
            card.ability.extra.odds, 
        }}
    end,

    calculate = function(self, card, context)
        if context.selling_card then
            if pseudorandom('dydb_doppio') < (G.GAME.probabilities.normal or 1) / card.ability.extra.odds then
                return {
                    func = function()
                        G.E_MANAGER:add_event(Event({
                        func = function()
                            local tag = Tag("tag_negative")
                            tag:set_ability()
                            add_tag(tag)
                            play_sound('holo1', 1.2 + math.random() * 0.1, 0.4)
                            return true
                            end
                        }))
                        return true
                        end,
                        message = "Tag Created !"
                    }
                end
            end
        end

}

return jokerInfo