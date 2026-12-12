trigger gg_trg_Boss_III_Phase_3_Init = null

function Trig_Boss_III_Phase_3_Init_Conditions returns boolean
    return GetUnitTypeId(udg_EM_BossUnit) == 0x6E303038 and GetUnitStatePercent(udg_EM_BossUnit, UNIT_STATE_LIFE, UNIT_STATE_MAX_LIFE) < 25.00
endfunction

function Trig_Boss_III_Phase_3_Init_Actions
    TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, udg_EM_BossUnit, "TRIGSTR_6260", gg_snd_AbominationYesAttack1, "TRIGSTR_6261", bj_TIMETYPE_ADD, 0, false)
    UnitAddAbility(GetTriggerUnit(), 0x41303553)
    DisableTrigger(GetTriggeringTrigger())
endfunction

function InitTrig_Boss_III_Phase_3_Init
    gg_trg_Boss_III_Phase_3_Init = CreateTrigger()
    DisableTrigger(gg_trg_Boss_III_Phase_3_Init)
    TriggerRegisterTimerEvent(gg_trg_Boss_III_Phase_3_Init, 1.00, true)
    TriggerAddCondition(gg_trg_Boss_III_Phase_3_Init, Condition(function Trig_Boss_III_Phase_3_Init_Conditions))
    TriggerAddAction(gg_trg_Boss_III_Phase_3_Init, function Trig_Boss_III_Phase_3_Init_Actions)
endfunction
