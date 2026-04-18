--Gets the most-played hand
function favhand()
	if not G.GAME or not G.GAME.current_round then return 'High Card' end
	local chosen_hand = 'High Card'
	local _handname, _played, _order = 'High Card', 0, -1 / 0
	for k, v in pairs(G.GAME.hands) do
		if v.played > _played or (v.played == _played and _order > v.order) then 
			_order = v.order
			_played = v.played
			_handname = k
		end
	end
	chosen_hand = _handname
	return chosen_hand
end

--for spoonful
local cor = Card.open
function Card:open()
	local orig = self.ability.extra or 1
	local poppins = #SMODS.find_card('j_dydb_spoonful')
	if poppins > 0 then
		for k, v in pairs(SMODS.find_card('j_dydb_spoonful')) do
			orig = orig + v.ability.extra.extrachoices
		end
		self.config.choose = math.floor(orig)
		self.ability.extra = math.floor(orig)
	end
	cor(self)
	G.E_MANAGER:add_event(Event({delay = 0.5, timer = 'REAL', func = function()
		if poppins > 0 then
			G.GAME.pack_choices = math.floor(self.ability.extra)
		end
		return true
	end }))
end

--for totb // stolen from polterworks
function add_crimbo_cards(scoring_hand)
	if #SMODS.find_card('j_dydb_illusion') > 0 then
		for i = 1, #G.hand.cards do
			table.insert(scoring_hand, G.hand.cards[i])
		end
	end
	if #SMODS.find_card('j_dydb_illusion') > 0 then
		for i = 1, #G.deck.cards do
			table.insert(scoring_hand, G.deck.cards[i])
		end
	end
end

function is_scoring_area(area)
	if area == G.play then return true end
	if #SMODS.find_card('j_dydb_illusion') > 0 then
		return area == G.hand or area == G.deck
	end
end