trigger gg_trg_Boss_III_Puke_Rain_Init = null

function Trig_Boss_III_Puke_Rain_Init_Actions
    udg_Boss3Pukes = 0
    EnableTrigger(gg_trg_Boss_III_Puke_Rain)
endfunction

function InitTrig_Boss_III_Puke_Rain_Init
    gg_trg_Boss_III_Puke_Rain_Init = CreateTrigger()
    DisableTrigger(gg_trg_Boss_III_Puke_Rain_Init)
    TriggerRegisterTimerEventPeriodic(gg_trg_Boss_III_Puke_Rain_Init, 20.00)
    TriggerAddAction(gg_trg_Boss_III_Puke_Rain_Init, function Trig_Boss_III_Puke_Rain_Init_Actions)
endfunction
