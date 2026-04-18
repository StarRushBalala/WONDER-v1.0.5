local BackInfo = SMODS.Back{
	key = "misprinted",  
        loc_txt = {      
        name = 'Misprinted Deck',      
        text = {
            "All Jokers that appear in the",
            "shop are {C:dark_edition}Misprinted{}",
            "{C:inactive}Sound warning lol",
        } 
    }, 
    unlocked = true,
    discovered = true,
	config = {},
    loc_vars = function(self, info_queue, center)
        return {vars = {}}
    end,
	pos = { x = 0, y = 4 },
	atlas = "PLH2",
    apply = function(self)
        G.GAME.modifiers.neon_deck = true
    end,
}

local ortalab_poll_edition = poll_edition
function poll_edition(key, _mod, _no_neg, _guaranteed, options)
    if G.GAME.modifiers.neon_deck then
      if key ~= 'standard_edition'..G.GAME.round_resets.ante then
            return {dydb_misprint = true, negative = false}
        end
    end
    return ortalab_poll_edition(key, _mod, _no_neg, _guaranteed, options)
end

local ortalab_card_for_shop = create_card_for_shop
function create_card_for_shop(area)
    local card = ortalab_card_for_shop(area)
    if G.GAME.modifiers.neon_deck and card.edition then
        card.ability.extra_cost = -1 * math.floor(card.cost / 2)
        G.E_MANAGER:add_event(Event({
            func = function()
                card:set_cost()
                return true
            end
        }))
    end
    
    return card
end

return backInfo