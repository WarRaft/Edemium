trigger gg_trg_Keeper_Transparent = null

function Trig_Keeper_Transparent_Actions
    udg_Transparent = udg_Transparent - 3.00
    SetUnitVertexColorBJ(gg_unit_n006_0028, 100, 100, 100, udg_Transparent)
    if udg_Transparent <= 0.00 then
        DisableTrigger(GetTriggeringTrigger())
    endif
endfunction

function InitTrig_Keeper_Transparent
    gg_trg_Keeper_Transparent = CreateTrigger()
    DisableTrigger(gg_trg_Keeper_Transparent)
    TriggerRegisterTimerEventPeriodic(gg_trg_Keeper_Transparent, 0.10)
    TriggerAddAction(gg_trg_Keeper_Transparent, function Trig_Keeper_Transparent_Actions)
endfunction
