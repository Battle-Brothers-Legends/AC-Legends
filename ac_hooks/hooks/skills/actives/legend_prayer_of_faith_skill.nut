::modAccessoryCompanions.HooksMod.hook("scripts/skills/actives/legend_prayer_of_faith_skill", function( q ) {

	q.onUse = @(__original) function(_user, _targetTile)
	{
		local ret = __original(_user, _targetTile);

		// Legends only blesses the user's own faction, this adds allied companions standing next to the user
		local myTile = _user.getTile();

		foreach( a in this.Tactical.Entities.getAllInstancesAsArray() )
		{
			if (a.getID() == _user.getID() || myTile.getDistanceTo(a.getTile()) > 1)
				continue;

			if (a.getFaction() == _user.getFaction() || !a.isAlliedWith(_user))
				continue;

			if ((a.getFlags().has("undead") && !a.getFlags().has("ghoul")) || a.getFlags().has("cultist"))
				continue;

			::Legends.Effects.grant(a, ::Legends.Effect.LegendPrayerOfFaith, function(_effect) {
				_effect.m.Resolve = this.getContainer().getActor().getBravery();
			}.bindenv(this));
		}

		return ret;
	}

});
