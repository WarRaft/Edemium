trigger gg_trg_Combat_Damage = null

function Trig_Combat_Damage_Actions
    if udg_CO_Damage then
        udg_CO_Damage = false
        udg_CO_Power = GetHeroStatBJ(bj_HEROSTAT_AGI, udg_Arct, true) + GetHeroStatBJ(bj_HEROSTAT_STR, udg_Arct, true) + GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true)
        udg_CO_Power = udg_CO_Power / 3
        udg_AbilityPower = I2R(udg_CO_Power) + I2R(udg_CO_Combo)
        UnitDamageTarget(udg_Arct, udg_AS_EnemyTarget, udg_AbilityPower, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
        udg_AbilityPower = udg_AbilityPower / 2.00
        SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) + udg_AbilityPower)
    endif
endfunction

function InitTrig_Combat_Damage
    gg_trg_Combat_Damage = CreateTrigger()
    TriggerAddAction(gg_trg_Combat_Damage, function Trig_Combat_Damage_Actions)
endfunction
