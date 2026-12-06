::modAccessoryCompanions.HooksMod.hook("scripts/entity/tactical/tactical_entity_manager", function( q ) {

	// an enemy that is still inside a companion when the last other enemy is gone gets digested, otherwise it would outlive the battle
	q.checkCombatFinished = @(__original) function( _forceFinish = false )
	{
		if (!_forceFinish && !this.m.IsCombatFinished && !this.m.Busy && this.getHostilesNum() == 0 && this.getInstancesOfFaction(this.Const.Faction.Player).len() != 0)
			this.digestSwallowedEnemies();

		__original(_forceFinish);
	}

	q.digestSwallowedEnemies <- function()
	{
		local factions = [this.Const.Faction.Player, this.Const.Faction.PlayerAnimals];
		local skills = ["actives.swallow_whole", "actives.legend_skin_ghoul_swallow_whole"];

		foreach( faction in factions )
		{
			foreach( eater in this.getInstancesOfFaction(faction) )
			{
				foreach( id in skills )
				{
					local skill = eater.getSkills().getSkillByID(id);

					if (skill == null || skill.getSwallowedEntity() == null)
						continue;

					local victim = skill.getSwallowedEntity();

					if (victim.isAlliedWithPlayer())
						continue;

					skill.m.SwallowedEntity = null;
					eater.getSkills().removeByID("effects.swallowed_whole");
					victim.getFlags().set("Devoured", false);
					this.Tactical.getTemporaryRoster().remove(victim);

					local tile = this.findEmptyTileNear(eater.getTile());

					// the victim is put back next to the companion and killed there, so it drops its gear and counts as a kill
					if (tile != null)
					{
						victim.setIsAlive(true);
						this.Tactical.addEntityToMap(victim, tile.Coords.X, tile.Coords.Y);
						victim.kill(eater, skill, this.Const.FatalityType.None, true);
					}
					// no room anywhere near, it is at least taken out of its party
					else if (victim.m.WorldTroop != null && ("Party" in victim.m.WorldTroop) && victim.m.WorldTroop.Party != null && !victim.m.WorldTroop.Party.isNull())
					{
						victim.m.WorldTroop.Party.removeTroop(victim.m.WorldTroop);
					}
				}
			}
		}
	}

	q.findEmptyTileNear <- function( _tile )
	{
		local checked = [_tile.ID];
		local current = [_tile];

		for( local step = 0; step < 4; step = ++step )
		{
			local next = [];

			foreach( tile in current )
			{
				for( local i = 0; i < 6; i = ++i )
				{
					if (!tile.hasNextTile(i))
						continue;

					local neighbor = tile.getNextTile(i);

					if (checked.find(neighbor.ID) != null)
						continue;

					if (neighbor.IsEmpty)
						return neighbor;

					checked.push(neighbor.ID);
					next.push(neighbor);
				}
			}

			current = next;
		}

		return null;
	}

});