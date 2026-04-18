local jokerInfo = {
    key = "rigoletto",
    pos = {x = 0, y = 13},
    soul_pos = {x = 0, y = 14},
    rarity = 4,
    atlas = "jokers",
    cost = 20,
    unlock = true,
    blueprint_compat = false,
    config = { 
        extra = {
        }
    },
    immutable = true,
    pools = { ["dydb_additions"] = true},
    loc_vars = function(self, info_queue, card)
        return {  
            vars = {
            }
        }
    end,

    calculate = function(self, card, context)
        --destroy joker
        local my_pos = nil
        for i = 1, #G.jokers.cards do
            if G.jokers.cards[i] == card then
                my_pos = i
                break
            end
        end

        if context.setting_blind then
            if
                not card.getting_sliced
                and not context.blueprint
                and my_pos
                and G.jokers.cards[my_pos + 1]
                and not SMODS.is_eternal(G.jokers.cards[my_pos + 1])
                and not G.jokers.cards[my_pos + 1].getting_sliced
            then
                local sliced_card = G.jokers.cards[my_pos + 1]
                sliced_card.getting_sliced = true
                G.GAME.joker_buffer = G.GAME.joker_buffer + 1
                G.E_MANAGER:add_event(Event({
                    func = function()
                        G.GAME.joker_buffer = 0
                        card:juice_up(0.8, 0.8)
                        sliced_card:start_dissolve({ HEX("57ecab") }, nil, 1.6)
                        play_sound("slice1", 0.96 + math.random() * 0.08)
                        return true
                    end,
                }))

                local eligibleJokers = {}
                for i = 1, #G.jokers.cards do
                    if G.jokers.cards[i].ability.name ~= card.ability.name and G.jokers.cards[i] ~= context.card then
                        eligibleJokers[#eligibleJokers + 1] = G.jokers.cards[i]
                    end
                end

                if #eligibleJokers > 0 then
                    G.E_MANAGER:add_event(Event({
                        func = function()
                            local card =
                                copy_card(pseudorandom_element(eligibleJokers, pseudoseed("dydb_rigoletto")), nil)
                            card:add_to_deck()
                            G.jokers:emplace(card)
                            return true
                        end,
                    }))
                    return {message = 'Dupliacted !', colour = G.C.TAROT}
                else
                    return {message = 'No Jokers ? O_o', colour = G.C.TAROT}
                end
            end
        end
    end,
}

return jokerInfo