function Dumb_yet_Dumber.is_food(card)
	local center = type(card) == "string" and G.P_CENTERS[card] or (card.config and card.config.center)
	if not center then return false end
	if center.pools and center.pools.Food then
		return true
	end
	if center.key == 'j_gros_michel' or
	center.key == 'j_egg' or
	center.key == 'j_ice_cream' or
	center.key == 'j_cavendish' or
	center.key == 'j_turtle_bean' or
	center.key == 'j_diet_cola' or
	center.key == 'j_popcorn' or
	center.key == 'j_ramen' or
	center.key == 'j_dydb_baguette' or
	center.key == 'j_selzer' then
		return true 
	end
	return card:is_pool('Food')
end

function Dumb_yet_Dumber.is_shit(card)
	local center = type(card) == "string" and G.P_CENTERS[card] or (card.config and card.config.center)
	if not center then return false end
	if center.pools and center.pools.shit then
		return true
	end
	if center.key == 'j_dydb_lets_go_gambling' or
	center.key == 'j_dydb_jack_black' or
	center.key == 'j_dydb_boy_kisser' or
	center.key == 'j_dydb_not_sigma' or
	center.key == 'j_dydb_four' or
	center.key == 'j_dydb_fish' or
	center.key == 'j_dydb_67_kid' or
	center.key == 'j_dydb_banana' or
	center.key == 'j_dydb_absolute_joker' or
	center.key == 'j_dydb_spoonful' or
	center.key == 'j_dydb_jimbo_files' or
	center.key == 'j_dydb_statement_dog' or
	center.key == 'j_dydb_stylish_joker' or
	center.key == 'j_dydb_though_puzzle' or
	center.key == 'j_dydb_im_out' then
		return true 
	end
	return card:is_pool('Shit')
end

function is_pool_center(center, pool)
	if pool == 'Food' then
		if center.pools and center.pools.Food then
			return true
		end
		if center.key == 'j_gros_michel' or
	    center.key == 'j_egg' or
		center.key == 'j_ice_cream' or
		center.key == 'j_cavendish' or
		center.key == 'j_turtle_bean' or
		center.key == 'j_diet_cola' or
		center.key == 'j_popcorn' or
		center.key == 'j_ramen' or
		center.key == 'j_selzer' then
			return true 
		end

	elseif pool == 'Shit' then
		if center.pools and center.pools.Shit then
			return true
		end
		if center.key == 'j_dydb_lets_go_gambling' or
		center.key == 'j_dydb_jack_black' or
		center.key == 'j_dydb_boy_kisser' or
		center.key == 'j_dydb_not_sigma' or
		center.key == 'j_dydb_four' or
		center.key == 'j_dydb_fish' or
		center.key == 'j_dydb_67_kid' or
		center.key == 'j_dydb_banana' or
		center.key == 'j_dydb_absolute_joker' or
		center.key == 'j_dydb_spoonful' or
		center.key == 'j_dydb_jimbo_files' or
		center.key == 'j_dydb_statement_dog' or
		center.key == 'j_dydb_stylish_joker' or
		center.key == 'j_dydb_im_out' then
			return true 
		end
    else
	    if center.pools then
			return not (not center.pools[pool])
		end 
	end 
end

function Card:is_pool(key)
	return self.gc and is_pool_center(self:gc(), key)
end