// With the essence system (Magic Concept on 19.5, Legends from 19.6) an essence used on a pet of the same beast makes it a champion
if (!("Legends" in ::getroottable()) || !("Essence" in ::Legends))
	return;

local champion = "scripts/skills/racial/champion_racial";
local petTypes = null;

// built on first use, the companion types are not loaded yet when this file is
local getPetTypes = function()
{
	if (petTypes != null)
		return petTypes;

	local T = ::Const.Companions.TypeList;
	petTypes = {
		alps = [T.Alp],
		alps_demon = [T.DemonAlp],
		basilisks = [T.BasiliskDrone],
		basilisks_sentry = [T.BasiliskSentry],
		direwolves = [T.Direwolf, T.DirewolfFrenzied],
		direwolves_white = [T.WhiteDirewolf],
		ghouls = [T.Nacho],
		ghouls_skin = [T.SkinGhoul],
		hyenas = [T.Hyena, T.HyenaFrenzied],
		hyenas_raging = [T.HyenaEnraged],
		kraken = [T.Kraken],
		lindwurms = [T.Noodle],
		lindwurms_stoll = [T.Stollwurm],
		schrats = [T.Schrat],
		schrats_greenwood = [T.GreenwoodSchrat],
		serpents = [T.Snake],
		spiders = [T.Spider],
		spiders_redback = [T.RedbackSpider],
		unholds = [T.Unhold, T.UnholdArmor],
		unholds_rock = [T.RockUnhold]
	};
	return petTypes;
};

// true when the pet took the essence
local makeChampion = function( _essence, _item )
{
	if (_item == null)
		return false;

	// "in" can miss fields a parent class has, so read them directly
	local quirks = null, petType = null;
	try
	{
		quirks = _item.m.Quirks;
		petType = _item.m.Type;
	}
	catch (error)
	{
		return false;
	}

	if (typeof quirks != "array" || petType == null)
		return false;

	local type = _essence.getEssenceType();
	local types = getPetTypes();
	if (!(type in types) || types[type].find(petType) == null || quirks.find(champion) != null)
		return false;

	quirks.push(champion);
	_item.updateCompanion();
	::Legends.Essence.playSound();
	return true;
};

local E = ::Legends.Essence;

local applyToStashItem = E.applyToStashItem;
E.applyToStashItem = function( _essence, _stash, _index )
{
	local entry = _stash.getItemAtIndex(_index);
	if (entry != null && makeChampion(_essence, entry.item))
		return true;

	return applyToStashItem.call(this, _essence, _stash, _index);
};

local applyToActor = E.applyToActor;
E.applyToActor = function( _essence, _actor )
{
	if (makeChampion(_essence, _actor.getItems().getItemAtSlot(::Const.ItemSlot.Accessory)))
		return true;

	return applyToActor.call(this, _essence, _actor);
};

::modAccessoryCompanions.HooksMod.hook("scripts/items/misc/legend_beast_essence_item", function ( q )
{
	q.getTooltip = @(__original) function()
	{
		local ret = __original();
		ret.push({
			id = 68,
			type = "text",
			icon = "ui/icons/special.png",
			text = "Can also be used on a pet of this beast that is not a champion yet, making it one."
		});
		return ret;
	}
});
