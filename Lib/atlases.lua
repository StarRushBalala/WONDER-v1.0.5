SMODS.Atlas {
	key = "modicon",
	path = "icon.png",
	px = 34,
	py = 34
}
SMODS.Atlas {
	key = "tags",
	path = "tags.png",
	px = 34,
	py = 34
}
SMODS.Atlas{
    key = 'blinds',
    path = 'blinds.png',
    px = 34,
    py = 34,
    frames = 21, 
    atlas_table = 'ANIMATION_ATLAS'
}
SMODS.Atlas{
    key = 'zodiacs',
    path = 'zodiacs.png',
    px = 71,
    py = 95
}

SMODS.Atlas({
    object_type = "Atlas",
    key = "PLH",
    path = "jokers.png",
    px = 71,
    py = 95,
})
SMODS.Atlas({
    key = "PLH2",
    path = "tarots.png",
    px = 71,
    py = 95,
})
SMODS.Atlas({
    object_type = "Atlas",
    key = "jokers",
    path = "community_jokers.png",
    px = 71,
    py = 95,
})
SMODS.Atlas({
    key = "tarots",
    path = "community_tarots.png",
    px = 71,
    py = 95,
})
SMODS.Atlas({
    key = "sleeves",
    path = "sleeves.png",
    px = 73,
    py = 95,
})
SMODS.Atlas({
    key = "IDK",
    path = "placeholders.png",
    px = 71,
    py = 95,
})



SMODS.ObjectType({
	key = "dydb_additions",
	default = "j_reserved parking",
	cards = {},
	inject = function(self)
		SMODS.ObjectType.inject(self)
		-- insert base game food jokers
	end,
})

SMODS.ObjectType({
	key = "dydb_packs",
	default = "j_reserved parking",
	cards = {},
	inject = function(self)
		SMODS.ObjectType.inject(self)
		-- insert base game food jokers
	end,
})

SMODS.ObjectType({
	key = "shitposts",
	default = "j_reserved parking",
	cards = {},
	inject = function(self)
		SMODS.ObjectType.inject(self)
		-- insert base game food jokers
	end,
})

SMODS.ObjectType({
	key = "buddies",
	default = "j_reserved_parking",
	cards = {},
	inject = function(self)
		SMODS.ObjectType.inject(self)
		-- insert base game food jokers
	end,
})
SMODS.ObjectType({
	key = "jojockers",
	default = "j_reserved_parking",
	cards = {},
	inject = function(self)
		SMODS.ObjectType.inject(self)
	end,
})