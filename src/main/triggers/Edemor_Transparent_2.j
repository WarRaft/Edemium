trigger gg_trg_Edemor_Transparent_2 = null

function Trig_Edemor_Transparent_2_Actions
    udg_Transparent = udg_Transparent + 3.00
    SetUnitVertexColorBJ(gg_unit_h00V_0029, 100, 100, 100, udg_Transparent)
    SetUnitVertexColorBJ(gg_unit_H000_0004, 100, 100, 100, udg_Transparent)
    if udg_Transparent >= 100.00 then
        ShowUnitHide(gg_unit_h00V_0029)
        ShowUnitHide(gg_unit_H000_0004)
        udg_Transparent = 0.00
        DestroyTrigger(GetTriggeringTrigger())
    endif
endfunction

function InitTrig_Edemor_Transparent_2
    gg_trg_Edemor_Transparent_2 = CreateTrigger()
    DisableTrigger(gg_trg_Edemor_Transparent_2)
    TriggerRegisterTimerEventPeriodic(gg_trg_Edemor_Transparent_2, 0.10)
    TriggerAddAction(gg_trg_Edemor_Transparent_2, function Trig_Edemor_Transparent_2_Actions)
endfunction
