::Legends.BackgroundsStats.BeastTamer <- {
	Hitpoints = [0, 5],
	Bravery = [5, 5],
	Stamina = [2, 5],
	MeleeSkill = [0, 5],
	RangedSkill = [12, 16],
	MeleeDefense = [2, 3],
	RangedDefense = [2, 5],
	Initiative = [10, 15]
};

::Legends.BackgroundModifiers.BeastTamer <- {
	Stash = ::Const.LegendMod.ResourceModifiers.Stash[2],
	Cooking = ::Const.LegendMod.ResourceModifiers.Cooking[2],
	Scout = ::Const.LegendMod.ResourceModifiers.Scout[3],
	Terrain = {
		Swamp = 0.03,
		Hills = 0.01,
		Forest = 0.03,
		SnowyForest = 0.03,
		LeaveForest = 0.03,
		AutumnForest = 0.03,
		Mountains = 0.03,
		Snow = 0.02,
		Badlands = 0.02,
		Tundra = 0.02,
		Steppe = 0.01,
		Desert = 0.01,
		Oasis = 0.01
	}
};

::Legends.BackgroundProfessionTrees.BeastTamer <- {
	CustomProfessionTree = null,
	Profession = {
		FavouredEnemyChance = 2,
		Roots = [],
		Known = [::Legends.Profession.LegendDogBreeder],
		Special = [::Legends.Profession.LegendFavouredEnemyBeast]
	}
};

::Legends.Backgrounds.addBackgroundDefObjects({
	BeastTamer = {
		HiringCost = 300,
		DailyCost = 16,
		Icon = "ui/backgrounds/beast_tamer_background.png"
	}
});
