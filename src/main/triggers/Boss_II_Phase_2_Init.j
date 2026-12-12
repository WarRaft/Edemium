trigger gg_trg_Boss_II_Phase_2_Init = null

function Trig_Boss_II_Phase_2_Init_Conditions returns boolean
    return GetUnitTypeId(udg_EM_BossUnit) == 0x6E303047 and GetUnitLifePercent(udg_EM_BossUnit) < 50.00
endfunction

function Trig_Boss_II_Phase_2_Init_Actions
    TransmissionFromUnitWithNameBJ(GetPlayersAll(), udg_EM_BossUnit, "TRIGSTR_6076", gg_snd_HPitLordYesAttack2, "TRIGSTR_6077", bj_TIMETYPE_ADD, 0, false)
    UnitAddAbilityBJ(0x41303553, GetTriggerUnit())
    UnitRemoveAbilityBJ(0x4130354F, GetTriggerUnit())
    EnableTrigger(gg_trg_Boss_II_Channel_Init)
    DisableTrigger(gg_trg_Boss_Creep_Spawn)
    DisableTrigger(GetTriggeringTrigger())
endfunction

function InitTrig_Boss_II_Phase_2_Init
    gg_trg_Boss_II_Phase_2_Init = CreateTrigger()
    DisableTrigger(gg_trg_Boss_II_Phase_2_Init)
    TriggerRegisterTimerEventPeriodic(gg_trg_Boss_II_Phase_2_Init, 1.00)
    TriggerAddCondition(gg_trg_Boss_II_Phase_2_Init, Condition(function Trig_Boss_II_Phase_2_Init_Conditions))
    TriggerAddAction(gg_trg_Boss_II_Phase_2_Init, function Trig_Boss_II_Phase_2_Init_Actions)
endfunction
