local card_stop_drag_ref = Card.stop_drag
function Card:stop_drag()
    local c = card_stop_drag_ref(self)

	local hand_cards = {}
    if self.area and (self.area == G.hand or self.area == G.play) then
		for i=1, #self.area.cards do
			local _card = self.area.cards[i]
			if _card.config.center.key == 'm_dydb_blueprint' then
				table.insert(hand_cards, {index = i, type = _card.config.center.key})
			end
		end
	end

	for i = #hand_cards, 1, -1 do
		local _index 	= hand_cards[i].index
		local _card 	= self.area.cards[_index]
		local _type 	= hand_cards[i].type
		local _target, _rank, _suit

		if _type == 'm_dydb_blueprint' then
			local changed
			local copy_rank = _index < #self.area.cards
			if copy_rank then
				changed 	= _card.base.value ~= _rank or _card.base.suit ~= _suit
				_target 	= self.area.cards[_index+1]
				_rank 	= _target.base.value -- get the true value
				_suit		= _target.base.suit
				assert(SMODS.change_base(_card, _suit, _rank))
			end
			--[[if not SMODS.has_enhancement(_target, 'm_dydb_blueprint') or _target == nil then
				changed = changed or (_card.config.center.no_rank == copy_rank)
				_card.config.center.no_rank 			= not copy_rank
				_card.config.center.no_suit 			= not copy_rank
				_card.config.center.replace_base_card 	= not copy_rank
			end]]
			if changed then
				_card:juice_up(0.5, 0.7)
				delay(1.0)
			end
		end
	end
    return c
end