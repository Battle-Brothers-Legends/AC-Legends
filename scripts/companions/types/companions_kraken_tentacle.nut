this.companions_kraken_tentacle <- this.inherit("scripts/entity/tactical/enemies/kraken_tentacle", {
	m = {},

	function create()
	{
		this.kraken_tentacle.create();
		this.m.IsActingImmediately = true;
		this.m.ConfidentMoraleBrush = "icon_confident";
	}

	function isGuest()
	{
		return true;
	}

	function onInit()
	{
		this.kraken_tentacle.onInit();
		this.m.BaseProperties.IsAffectedByRain = false;
	}

	function onFactionChanged()
	{
		this.kraken_tentacle.onFactionChanged();
		this.getSprite("body").setHorizontalFlipping(this.isAlliedWithPlayer());

		if (!this.Tactical.State.isScenarioMode())
		{
			local f = this.World.FactionManager.getFaction(this.getFaction());

			if (f != null)
				this.getSprite("socket").setBrush(f.getTacticalBase());
		}
		else
			this.getSprite("socket").setBrush(this.Const.FactionBase[this.getFaction()]);
	}

	function onActorKilled( _actor, _tile, _skill )
	{
		this.kraken_tentacle.onActorKilled(_actor, _tile, _skill);

		if (this.m.Parent != null && !this.m.Parent.isNull())
			this.m.Parent.shareKillXP(_actor);
	}

	// tentacles keep their own stats and only take on the quirks of the kraken
	function applyCompanionScaling( _item )
	{
		foreach (quirk in _item.m.Quirks)
		{
			local perk = this.new(quirk);

			if (this.m.Skills.hasSkill(perk.getID()))
				continue;

			if ("IsForceEnabled" in perk.m)
				perk.m.IsForceEnabled = true;
			this.m.Skills.add(perk);
		}
	}
});
