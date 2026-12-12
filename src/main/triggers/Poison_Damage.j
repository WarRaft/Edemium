trigger gg_trg_Poison_Damage = null

function Trig_Poison_Damage_Func001A
    UnitDamageTarget(udg_Arct, GetEnumUnit(), I2R(udg_CO_Power), true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
endfunction

function Trig_Poison_Damage_Actions
    ForGroupBJ(udg_PoisonGroup, function Trig_Poison_Damage_Func001A)
endfunction

function InitTrig_Poison_Damage
    gg_trg_Poison_Damage = CreateTrigger()
    TriggerRegisterTimerEvent(gg_trg_Poison_Damage, 1.00, true)
    TriggerAddAction(gg_trg_Poison_Damage, function Trig_Poison_Damage_Actions)
endfunction
