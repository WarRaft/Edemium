trigger gg_trg_Edemor_Transparent = null

function Trig_Edemor_Transparent_Actions
    udg_Transparent = udg_Transparent + 2.00
    SetUnitVertexColorBJ(gg_unit_h00V_0063, 100, 100, 100, udg_Transparent)
    if udg_Transparent >= 100.00 then
        ShowUnit(gg_unit_h00V_0063, false)
        udg_Transparent = 0.00
        DisableTrigger(GetTriggeringTrigger())
    endif
endfunction

function InitTrig_Edemor_Transparent
    gg_trg_Edemor_Transparent = CreateTrigger()
    DisableTrigger(gg_trg_Edemor_Transparent)
    TriggerRegisterTimerEvent(gg_trg_Edemor_Transparent, 0.10, true)
    TriggerAddAction(gg_trg_Edemor_Transparent, function Trig_Edemor_Transparent_Actions)
endfunction
