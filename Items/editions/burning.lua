local pitch = 1

local editionInfo = {
    key = "burning",
    weight = 7,
    shader = "evil_whatsapp",
    in_shop = true,
    extra_cost = 6,
    config = {extra = {e_score = 1.05}},
    sound = {
        sound = "dydb_xscore",
        per = 1,
        vol = 0.6,
    },
    get_weight = function(self)
        return G.GAME.edition_rate * self.weight
    end,
    loc_vars = function(self, info_queue)
        return {vars = { self.config.e_score }}
    end,
    --[[calculate = function(self, card, context)
        if context.after and (context.cardarea == G.play or context.cardarea == G.consumeables or context.cardarea == G.jokers) then
            G.E_MANAGER:add_event(Event({func = function() 
                G.GAME.chips = to_big(G.GAME.chips)
                G.HUD:get_UIE_by_ID('chip_UI_count'):juice_up(0.4, 0.4)
            return true end}))
            return { xscore = 2 }
        end
    end]]
	calculate = function(self, card, context)       
        local pitch = 1
        if context.before then
            pitch = 1
        end
		if context.after and (context.cardarea == G.play or context.cardarea == G.consumeables or context.cardarea == G.jokers) then
            pitch = pitch + 0.2
			G.E_MANAGER:add_event(Event({func = function() 
				G.GAME.chips = to_big(G.GAME.chips)*1.5
                play_sound('dydb_xscore', pitch, 0.5)
				G.HUD:get_UIE_by_ID('chip_UI_count'):juice_up(0.4, 0.4)
			return true end}))
			card_eval_status_text(card, 'jokers', nil, percent, nil, {message = "X1.5 Score", colour =  G.C.PURPLE, edition = true})
		end
	end
}

return editionInfo