::modAccessoryCompanions.HooksMod.hook("scripts/contracts/contracts/arena_contract", function( q ) {

	q.getScaledDifficultyMult = @(__original) function()
	{
		local p = this.World.State.getPlayer().getStrengthWithoutCompanions();
		p = p / this.World.getPlayerRoster().getSize();
		p = p * 12;
		local s = this.Math.maxf(0.75, 1.0 * this.Math.pow(0.01 * p, 0.95) + this.Math.minf(0.5, (this.World.getTime().Days + this.World.Statistics.getFlags().getAsInt("ArenaFightsWon")) * 0.01));
		local d = this.Math.minf(5.0, s);
		return d * this.Const.Difficulty.EnemyMult[this.World.Assets.getCombatDifficulty()];
	}

});