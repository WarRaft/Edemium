trigger gg_trg_Boss_II_Channel_Init = null

function Trig_Boss_II_Channel_Init_Conditions returns boolean
    return GetUnitTypeId(udg_EM_BossUnit) == 0x6E303047
endfunction

function Trig_Boss_II_Channel_Init_Actions
    EnableTrigger(gg_trg_Boss_II_Channel_Periodic)
    StartTimerBJ(udg_Boss2Timer, false, 5.00)
    if GetRandomInt(1, 2) == 1 then
        TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, udg_EM_BossUnit, "TRIGSTR_6078", gg_snd_PitLordYesAttack1, "TRIGSTR_6079", bj_TIMETYPE_ADD, 0, false)
    else
        TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, udg_EM_BossUnit, "TRIGSTR_6080", gg_snd_PitLordWhat1, "TRIGSTR_6081", bj_TIMETYPE_ADD, 0, false)
    endif
endfunction

function InitTrig_Boss_II_Channel_Init
    gg_trg_Boss_II_Channel_Init = CreateTrigger()
    DisableTrigger(gg_trg_Boss_II_Channel_Init)
    TriggerRegisterTimerEvent(gg_trg_Boss_II_Channel_Init, 10.00, true)
    TriggerAddCondition(gg_trg_Boss_II_Channel_Init, Condition(function Trig_Boss_II_Channel_Init_Conditions))
    TriggerAddAction(gg_trg_Boss_II_Channel_Init, function Trig_Boss_II_Channel_Init_Actions)
endfunction
