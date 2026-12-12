trigger gg_trg_Cinematic_Transparent = null

function Trig_Cinematic_Transparent_Actions
    udg_Transparent = udg_Transparent + 1.40
    SetUnitVertexColorBJ(udg_Arct, 100, 100, 100, udg_Transparent)
endfunction

function InitTrig_Cinematic_Transparent
    gg_trg_Cinematic_Transparent = CreateTrigger()
    DisableTrigger(gg_trg_Cinematic_Transparent)
    TriggerRegisterTimerEventPeriodic(gg_trg_Cinematic_Transparent, 0.10)
    TriggerAddAction(gg_trg_Cinematic_Transparent, function Trig_Cinematic_Transparent_Actions)
endfunction
