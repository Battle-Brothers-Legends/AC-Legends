if (!("Companions" in ::Const))
{
	::Const.Companions <- {};
}

::Const.Companions.AttainableQuirks <- [
	"scripts/skills/perks/perk_anticipation",
	"scripts/skills/perks/perk_battering_ram",
	"scripts/skills/perks/perk_berserk",
	"scripts/skills/perks/perk_colossus",	
	"scripts/skills/perks/perk_dodge",
	"scripts/skills/perks/perk_fearsome",
	"scripts/skills/perks/perk_legend_last_stand",
	"scripts/skills/perks/perk_legend_alert",
	"scripts/skills/perks/perk_legend_battleheart",
	"scripts/skills/perks/perk_legend_freedom_of_movement",
	"scripts/skills/perks/perk_legend_terrifying_visage",	
	"scripts/skills/perks/perk_nimble",
	"scripts/skills/perks/perk_nine_lives",
	"scripts/skills/perks/perk_pathfinder",
	"scripts/skills/perks/perk_relentless",
	"scripts/skills/perks/perk_stalwart",
	"scripts/skills/perks/perk_underdog"
];

::Const.Companions.AttainableQuirksBeasts <- [ //Undead cannot get those quirks
	"scripts/skills/perks/perk_battle_flow",
	"scripts/skills/perks/perk_legend_feint",
	"scripts/skills/perks/perk_fortified_mind",
	"scripts/skills/perks/perk_hold_out",
	"scripts/skills/perks/perk_legend_assured_conquest",
	"scripts/skills/perks/perk_legend_back_to_basics",
	"scripts/skills/perks/perk_legend_bloodbath",
	"scripts/skills/perks/perk_legend_mind_over_body",
	"scripts/skills/perks/perk_legend_second_wind",
	"scripts/skills/perks/perk_legend_true_believer",
	"scripts/skills/perks/perk_legend_rebound",
	"scripts/skills/perks/perk_steadfast",
	"scripts/skills/perks/perk_steel_brow"
];

::Const.Companions.AttainableQuirksPhysical <- [ //Alp cannot get those perks
	"scripts/skills/perks/perk_backstabber",
	"scripts/skills/perks/perk_coup_de_grace",
	"scripts/skills/perks/perk_crippling_strikes",
	"scripts/skills/perks/perk_devastating_strikes",
	"scripts/skills/perks/perk_legend_flux",
	"scripts/skills/perks/perk_duelist",
	"scripts/skills/perks/perk_fast_adaption",
	"scripts/skills/perks/perk_head_hunter",
	"scripts/skills/perks/perk_killing_frenzy",
	"scripts/skills/perks/perk_legend_clarity",
	"scripts/skills/perks/perk_legend_hair_splitter",
	"scripts/skills/perks/perk_legend_lacerate",
	"scripts/skills/perks/perk_legend_muscularity",
	"scripts/skills/perks/perk_legend_onslaught",
	"scripts/skills/perks/perk_legend_in_the_zone",
	"scripts/skills/perks/perk_overwhelm",
	"scripts/skills/perks/perk_legend_push_the_advantage",
	"scripts/skills/perks/perk_legend_slaughterer",
	"scripts/skills/perks/perk_sundering_strikes",
	"scripts/skills/perks/perk_legend_vengeance"
];

::Const.Companions.AttainableQuirksActive <- [ //Available after lvl 11
	"scripts/skills/perks/perk_adrenalin",
	"scripts/skills/perks/perk_footwork",
	"scripts/skills/perks/perk_indomitable",
	"scripts/skills/perks/perk_legend_perfect_focus",
	"scripts/skills/perks/perk_legend_return_favor",
	"scripts/skills/perks/perk_taunt"
];
