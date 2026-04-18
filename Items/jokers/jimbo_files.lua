local jokerInfo = {
    key = "jimbo_files",
    pos = { x = 0, y = 0 }, 
    atlas = 'PLH',
    rarity = 2,
    cost = 6,
    unlocked = true,
    blueprint_compat = true,
    config = { 
        extra = {
            chips_min = -50,
            chips_max = 120,
            mult_min = -20,
            mult_max = 40,
            dollars_min = -4,
            dollars_max = 8,
            xmult_min = 0.1,
            xmult_max = 12,
            xchips_min = 0.1,
            xchips_max = 12,
            emult_min = 0.5,
            emult_max = 2,
            echips_min = 0.5,
            echips_max = 2,
        } 
    },
    pools = {["dydb_additions"] = true, ["dydb_packs"] = true, ["shitposts"] = true },

    calculate = function(self, card, context)
        if context.joker_main then
            local loot_table = {'chips', 'mult', 'xmult', 'xchips', 'emult', 'echips', 'dollars'}
            local chosen_reward = pseudorandom_element(loot_table, 'dydb_jimbo_files_reward')

            if chosen_reward == 'chips' then
                return {
                    chips = pseudorandom('jimbo_files_chips', card.ability.extra.chips_min, card.ability.extra.chips_max)
                }
            elseif chosen_reward == 'mult' then
                return {
                    mult = pseudorandom('jimbo_files_mult', card.ability.extra.mult_min, card.ability.extra.mult_max)
                }
            elseif chosen_reward == 'xmult' then
                local xmult_int = pseudorandom('jimbo_files_xmult', card.ability.extra.xmult_min, card.ability.extra.xmult_max)
                return {
                    x_mult = xmult_int
                }
            elseif chosen_reward == 'xchips' then
                local xchips_int = pseudorandom('jimbo_files_xchips', card.ability.extra.xchips_min, card.ability.extra.xchips_max)
                return {
                    x_chips = xchips_int
                }
            elseif chosen_reward == 'emult' then
                local emult_int = pseudorandom('jimbo_files_emult', card.ability.extra.emult_min, card.ability.extra.emult_max)
                return {
                    emult = emult_int
                }
            elseif chosen_reward == 'echips' then
                local echips_int = pseudorandom('jimbo_files_echips', card.ability.extra.echips_min, card.ability.extra.echips_max)
                return {
                    echips = echips_int
                }
            elseif chosen_reward == 'dollars' then
                local amount = pseudorandom('jimbo_files_dollars', card.ability.extra.dollars_min, card.ability.extra.dollars_max)
                ease_dollars(amount)
                return {
                    message = localize('$') .. amount,
                    colour = G.C.MONEY
                }
            end
        end
    end
}

return jokerInfo