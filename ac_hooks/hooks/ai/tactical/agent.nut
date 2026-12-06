::modAccessoryCompanions.HooksMod.hook("scripts/ai/tactical/agent", function( q ) {

	// Companions can not hit their own side, so one does not hold back an attack because an ally is in the way
	q.setActor = @(__original) function( _a )
	{
		__original(_a);

		if (_a != null && _a.isCompanion())
			this.m.Properties.TargetPriorityHittingAlliesMult = 1.0;
	}

});