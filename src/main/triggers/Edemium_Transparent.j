trigger gg_trg_Edemium_Transparent = null

function Trig_Edemium_Transparent_Actions
    udg_Transparent = udg_Transparent - 4.00
    SetUnitVertexColorBJ(udg_Arct, 100, 100, 100, udg_Transparent)
    if udg_Transparent <= 0.00 then
        DisableTrigger(GetTriggeringTrigger())
    endif
endfunction

function InitTrig_Edemium_Transparent
    gg_trg_Edemium_Transparent = CreateTrigger()
    DisableTrigger(gg_trg_Edemium_Transparent)
    TriggerRegisterTimerEventPeriodic(gg_trg_Edemium_Transparent, 0.10)
    TriggerAddAction(gg_trg_Edemium_Transparent, function Trig_Edemium_Transparent_Actions)
endfunction
