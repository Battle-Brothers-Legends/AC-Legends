::modAccessoryCompanions.HooksMod.hook("scripts/entity/tactical/actor", function( q ) {

	q.m.ActorFactionForAC <- 0;

	q.getActorFactionForAC <- function()
	{
		return this.m.ActorFactionForAC;
	}

	q.isCompanion <- function()
	{
		return this.ClassName.find("companions_") == 0;
	}

	q.onDeath = @(__original) function(_killer, _skill, _tile, _fatalityType)
	{
		this.m.ActorFactionForAC = this.getFaction();

		// Dog Breeder, the Legends profession: a companion that goes down without a fatality has a chance to live, and then keeps its item
		if (this.ClassName.find("companions_") == 0 && this.m.Item != null && !this.m.Item.isNull() && this.m.Item.m.Entity != null && this.m.Item.m.Entity.getID() == this.getID())
			::Legends.Professions.onAnimalDowned(this, _fatalityType);

		__original( _killer, _skill, _tile, _fatalityType );
	}

	q.isPlayerControlled = @(__original) function()
	{
		return this.getFaction() <= this.Const.Faction.PlayerAnimals && this.m.IsControlledByPlayer;
	}

	q.onResurrected = @(__original) function(_info)
	{
		__original(_info);
		this.getFlags().add("IsSummoned");
	}

});