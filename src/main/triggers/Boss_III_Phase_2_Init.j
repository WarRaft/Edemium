trigger gg_trg_Boss_III_Phase_2_Init = null

function Trig_Boss_III_Phase_2_Init_Conditions returns boolean
    return GetUnitTypeId(udg_EM_BossUnit) == 0x6E303038 and GetUnitLifePercent(udg_EM_BossUnit) < 50.00
endfunction

function Trig_Boss_III_Phase_2_Init_Actions
    TransmissionFromUnitWithNameBJ(GetPlayersAll(), udg_EM_BossUnit, "TRIGSTR_6256", gg_snd_AbominationYesAttack2, "TRIGSTR_6257", bj_TIMETYPE_ADD, 0, false)
    udg_Boss3Pukes = 0
    EnableTrigger(gg_trg_Boss_III_Phase_3_Init)
    EnableTrigger(gg_trg_Boss_III_Puke_Rain)
    DisableTrigger(GetTriggeringTrigger())
endfunction

function InitTrig_Boss_III_Phase_2_Init
    gg_trg_Boss_III_Phase_2_Init = CreateTrigger()
    DisableTrigger(gg_trg_Boss_III_Phase_2_Init)
    TriggerRegisterTimerEventPeriodic(gg_trg_Boss_III_Phase_2_Init, 1.00)
    TriggerAddCondition(gg_trg_Boss_III_Phase_2_Init, Condition(function Trig_Boss_III_Phase_2_Init_Conditions))
    TriggerAddAction(gg_trg_Boss_III_Phase_2_Init, function Trig_Boss_III_Phase_2_Init_Actions)
endfunction
