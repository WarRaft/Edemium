trigger gg_trg_Boss_III_Portal_Damage = null

function Trig_Boss_III_Portal_Damage_Conditions returns boolean
    return GetSpellAbilityId() == 0x41303545 and GetUnitTypeId(GetTriggerUnit()) == 0x68303039
endfunction

function Trig_Boss_III_Portal_Damage_Actions
    TriggerSleepAction(0.70)
    udg_AbilityPower = 100.00 * I2R(udg_Difficulty)
    UnitDamageTarget(udg_Arct, udg_EM_BossUnit, udg_AbilityPower, true, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_MAGIC, WEAPON_TYPE_WHOKNOWS)
endfunction

function InitTrig_Boss_III_Portal_Damage
    gg_trg_Boss_III_Portal_Damage = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Boss_III_Portal_Damage, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Boss_III_Portal_Damage, Condition(function Trig_Boss_III_Portal_Damage_Conditions))
    TriggerAddAction(gg_trg_Boss_III_Portal_Damage, function Trig_Boss_III_Portal_Damage_Actions)
endfunction
