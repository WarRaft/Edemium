trigger gg_trg_Boss_II_Phase_2_Init = null

function Trig_Boss_II_Phase_2_Init_Conditions returns boolean
    return GetUnitTypeId(udg_EM_BossUnit) == 0x6E303047 and GetUnitStatePercent(udg_EM_BossUnit, UNIT_STATE_LIFE, UNIT_STATE_MAX_LIFE) < 50.00
endfunction

function Trig_Boss_II_Phase_2_Init_Actions
    TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, udg_EM_BossUnit, "TRIGSTR_6076", gg_snd_HPitLordYesAttack2, "TRIGSTR_6077", bj_TIMETYPE_ADD, 0, false)
    UnitAddAbility(GetTriggerUnit(), 0x41303553)
    UnitRemoveAbility(GetTriggerUnit(), 0x4130354F)
    EnableTrigger(gg_trg_Boss_II_Channel_Init)
    DisableTrigger(gg_trg_Boss_Creep_Spawn)
    DisableTrigger(GetTriggeringTrigger())
endfunction

function InitTrig_Boss_II_Phase_2_Init
    gg_trg_Boss_II_Phase_2_Init = CreateTrigger()
    DisableTrigger(gg_trg_Boss_II_Phase_2_Init)
    TriggerRegisterTimerEvent(gg_trg_Boss_II_Phase_2_Init, 1.00, true)
    TriggerAddCondition(gg_trg_Boss_II_Phase_2_Init, Condition(function Trig_Boss_II_Phase_2_Init_Conditions))
    TriggerAddAction(gg_trg_Boss_II_Phase_2_Init, function Trig_Boss_II_Phase_2_Init_Actions)
endfunction
