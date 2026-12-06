this.companions_kraken <- this.inherit("scripts/entity/tactical/enemies/kraken", {
	m = {
		Item = null,
		Name = "Kraken"
	},

	function create()
	{
		this.kraken.create();
		this.m.IsActingImmediately = true;
		this.m.ConfidentMoraleBrush = "icon_confident";
	}

	function isGuest()
	{
		return true;
	}

	function setItem( _i )
	{
		if (typeof _i == "instance")
			this.m.Item = _i;
		else
			this.m.Item = this.WeakTableRef(_i);
	}

	function setName( _n )
	{
		this.m.Name = _n;
	}

	function getName()
	{
		return this.m.Name;
	}

	function setVariant( _v )
	{
	}

	function getLootForTile( _killer, _loot )
	{
		return this.actor.getLootForTile(_killer, _loot);
	}

	function removeTentacles()
	{
		foreach (t in this.m.Tentacles)
		{
			if (t.isNull())
				continue;

			t.setParent(null);

			if (t.isPlacedOnMap())
				t.killSilently();
		}

		this.m.Tentacles = [];
	}

	function onDeath( _killer, _skill, _tile, _fatalityType )
	{
		if (_tile != null)
		{
			local body = this.getSprite("body");
			local decal = _tile.spawnDetail("bust_kraken_body_01_dead", this.Const.Tactical.DetailFlag.Corpse, false);
			decal.Color = body.Color;
			decal.Saturation = body.Saturation;
			decal.Scale = 0.95;
			this.spawnTerrainDropdownEffect(_tile);
			this.spawnFlies(_tile);
		}

		this.removeTentacles();
		local corpse = this.generateCorpse(_tile, _fatalityType, _killer);

		if (_tile == null)
			this.Tactical.Entities.addUnplacedCorpse(corpse);
		else
		{
			_tile.Properties.set("Corpse", corpse);
			this.Tactical.Entities.addCorpse(_tile);
		}

		this.actor.onDeath(_killer, _skill, _tile, _fatalityType);

		if (this.m.Item != null && !this.m.Item.isNull())
		{
			this.m.Item.setEntity(null);

			if (this.m.Item.getContainer() != null)
			{
				if (this.m.Item.getCurrentSlotType() == this.Const.ItemSlot.Bag)
					this.m.Item.getContainer().removeFromBag(this.m.Item.get());
				else
					this.m.Item.getContainer().unequip(this.m.Item.get());
			}

			this.m.Item = null;
		}
	}

	function onFactionChanged()
	{
		this.kraken.onFactionChanged();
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
		this.kraken.onActorKilled(_actor, _tile, _skill);
		this.shareKillXP(_actor);
	}

	function shareKillXP( _actor )
	{
		if (this.getFaction() != this.Const.Faction.Player && this.getFaction() != this.Const.Faction.PlayerAnimals)
			return;

		local XPgroup = _actor.getXPValue();
		local brothers = this.Tactical.Entities.getInstancesOfFaction(this.Const.Faction.Player);

		foreach (bro in brothers)
		{
			bro.addXP(this.Math.max(1, this.Math.floor(XPgroup / brothers.len())));

			local acc = bro.getItems().getItemAtSlot(this.Const.ItemSlot.Accessory);
			if (acc != null && "setType" in acc)
				if (acc.getType() != null)
					acc.addXP(this.Math.max(1, this.Math.floor(XPgroup / brothers.len())));
		}
	}

	function onPlacedOnMap()
	{
		this.actor.onPlacedOnMap();
		this.getTile().IsHidingEntity = false;
	}

	function spawnTentacle( _tile )
	{
		local tentacle = this.Tactical.spawnEntity("scripts/companions/types/companions_kraken_tentacle", _tile.Coords);
		tentacle.setParent(this);
		tentacle.setFaction(this.getFaction());
		tentacle.setMode(this.m.IsEnraged ? 1 : 0);
		tentacle.m.IsSummoned = true;

		if (this.m.Item != null && !this.m.Item.isNull())
			tentacle.applyCompanionScaling(this.m.Item);

		this.m.Tentacles.push(this.WeakTableRef(tentacle));
		return tentacle;
	}

	function findTentacleTile( _range )
	{
		local mapSize = this.Tactical.getMapSize();
		local myTile = this.getTile();

		for (local attempts = 0; attempts < 500; ++attempts)
		{
			local x = this.Math.rand(this.Math.max(0, myTile.SquareCoords.X - _range), this.Math.min(mapSize.X - 1, myTile.SquareCoords.X + _range));
			local y = this.Math.rand(this.Math.max(0, myTile.SquareCoords.Y - _range), this.Math.min(mapSize.Y - 1, myTile.SquareCoords.Y + _range));
			local tile = this.Tactical.getTileSquare(x, y);

			if (tile.IsEmpty)
				return tile;
		}

		return null;
	}

	function onTentacleDestroyed()
	{
		if (!this.isAlive() || this.isDying())
			return;

		++this.m.TentaclesDestroyed;

		foreach (i, t in this.m.Tentacles)
		{
			if (t.isNull() || t.isDying() || !t.isAlive())
			{
				this.m.Tentacles.remove(i);
				break;
			}
		}

		local hitInfo = clone this.Const.Tactical.HitInfo;
		hitInfo.DamageRegular = this.Math.max(35, 190 - (this.m.TentaclesDestroyed - 1) * 5);
		hitInfo.DamageDirect = 1.0;
		hitInfo.BodyPart = this.Const.BodyPart.Head;
		hitInfo.BodyDamageMult = 1.0;
		hitInfo.FatalityChanceMult = 0.0;
		this.onDamageReceived(this, null, hitInfo);

		if (!this.isAlive() || this.isDying())
			return;

		local numTentacles = this.Math.max(4, this.Math.min(8, this.Math.ceil(this.getHitpointsPct() * 2.0 * 8)));

		while (this.m.Tentacles.len() < numTentacles)
		{
			local tile = this.findTentacleTile(8);

			if (tile == null)
				break;

			this.spawnTentacle(tile).riseFromGround();
		}
	}

	function onInit()
	{
		this.actor.onInit();
		local b = this.m.BaseProperties;
		b.setValues(this.Const.Tactical.Actor.Kraken);
		b.IsAffectedByNight = false;
		b.IsAffectedByRain = false;
		b.IsImmuneToKnockBackAndGrab = true;
		b.IsImmuneToStun = true;
		b.IsImmuneToPoison = true;
		b.IsMovable = false;
		b.IsAffectedByInjuries = false;
		b.IsRooted = true;
		b.IsImmuneToDisarm = true;
		this.m.ActionPoints = b.ActionPoints;
		this.m.Hitpoints = b.Hitpoints;
		this.m.CurrentProperties = clone b;
		this.m.ActionPointCosts = this.Const.DefaultMovementAPCost;
		this.m.FatigueCosts = this.Const.DefaultMovementFatigueCost;

		this.addSprite("socket").setBrush("bust_base_beasts");
		local body = this.addSprite("body");
		body.setBrush("bust_kraken_body_01");

		if (this.Math.rand(0, 100) < 90)
			body.varySaturation(0.2);

		if (this.Math.rand(0, 100) < 90)
			body.varyColor(0.08, 0.08, 0.08);

		this.addDefaultStatusSprites();
		this.setSpriteOffset("arrow", this.createVec(20, 190));
		this.m.Skills.add(this.new("scripts/skills/actives/kraken_devour_skill"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_hold_out"));
		this.m.Skills.add(this.new("scripts/skills/perks/perk_steel_brow"));
		::Legends.Perks.grant(this, ::Legends.Perk.LegendClarity);

		for (local i = 0; i < 8; ++i)
		{
			local tile = this.findTentacleTile(6);

			if (tile != null)
				this.spawnTentacle(tile);
		}
	}

	function applyCompanionScaling()
	{
		local propertiesNew =
		{
			ActionPoints = 9,
			Hitpoints = this.m.Item.m.Attributes.Hitpoints,
			Stamina = this.m.Item.m.Attributes.Stamina,
			Bravery = this.m.Item.m.Attributes.Bravery,
			Initiative = this.m.Item.m.Attributes.Initiative,
			MeleeSkill = this.m.Item.m.Attributes.MeleeSkill,
			RangedSkill = this.m.Item.m.Attributes.RangedSkill,
			MeleeDefense = this.m.Item.m.Attributes.MeleeDefense,
			RangedDefense = this.m.Item.m.Attributes.RangedDefense,
			Armor = [1600, 1600],
			FatigueEffectMult = 1.0,
			MoraleEffectMult = 1.0,
			FatigueRecoveryRate = 25
		};
		local propertiesBase = this.m.BaseProperties;
		propertiesBase.setValues(propertiesNew);
		this.m.CurrentProperties = propertiesBase;
		this.m.Hitpoints = propertiesBase.Hitpoints;

		if ("Assets" in this.World && this.World.Assets != null && this.World.Assets.getCombatDifficulty() == this.Const.Difficulty.Legendary)
			this.m.Hitpoints = propertiesBase.Hitpoints * 1.5;

		foreach (quirk in this.m.Item.m.Quirks)
		{
			local perk = this.new(quirk);
			if ("IsForceEnabled" in perk.m)
				perk.m.IsForceEnabled = true;
			this.m.Skills.add(perk);
		}

		foreach (t in this.m.Tentacles)
		{
			if (!t.isNull() && t.isAlive())
				t.applyCompanionScaling(this.m.Item);
		}
	}
});
