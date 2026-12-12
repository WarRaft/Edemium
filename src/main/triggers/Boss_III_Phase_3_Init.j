trigger gg_trg_Boss_III_Phase_3_Init = null

function Trig_Boss_III_Phase_3_Init_Conditions returns boolean
    return GetUnitTypeId(udg_EM_BossUnit) == 0x6E303038 and GetUnitLifePercent(udg_EM_BossUnit) < 25.00
endfunction

function Trig_Boss_III_Phase_3_Init_Actions
    TransmissionFromUnitWithNameBJ(GetPlayersAll(), udg_EM_BossUnit, "TRIGSTR_6260", gg_snd_AbominationYesAttack1, "TRIGSTR_6261", bj_TIMETYPE_ADD, 0, false)
    UnitAddAbilityBJ(0x41303553, GetTriggerUnit())
    DisableTrigger(GetTriggeringTrigger())
endfunction

function InitTrig_Boss_III_Phase_3_Init
    gg_trg_Boss_III_Phase_3_Init = CreateTrigger()
    DisableTrigger(gg_trg_Boss_III_Phase_3_Init)
    TriggerRegisterTimerEventPeriodic(gg_trg_Boss_III_Phase_3_Init, 1.00)
    TriggerAddCondition(gg_trg_Boss_III_Phase_3_Init, Condition(function Trig_Boss_III_Phase_3_Init_Conditions))
    TriggerAddAction(gg_trg_Boss_III_Phase_3_Init, function Trig_Boss_III_Phase_3_Init_Actions)
endfunction
