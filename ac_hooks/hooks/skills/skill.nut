::modAccessoryCompanions.HooksMod.hookTree("scripts/skills/skill", function( q ) {

	// Companions can not hit their own side: their area attacks pass over allies and a missed shot is not diverted onto one
	q.attackEntity = @(__original) function( _user, _targetEntity, _allowDiversion = true )
	{
		if (_targetEntity != null && _user.isCompanion() && _user.isAlliedWith(_targetEntity))
			return false;

		return __original(_user, _targetEntity, _allowDiversion);
	}

});