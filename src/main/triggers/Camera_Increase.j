trigger gg_trg_Camera_Increase = null

function Trig_Camera_Increase_Actions
    if udg_CameraDistance < udg_CameraMax then
        udg_CameraDistance = udg_CameraDistance + 100
    endif
endfunction

function InitTrig_Camera_Increase
    gg_trg_Camera_Increase = CreateTrigger()
    DisableTrigger(gg_trg_Camera_Increase)
    TriggerRegisterPlayerKeyEventBJ(gg_trg_Camera_Increase, Player(0), bj_KEYEVENTTYPE_DEPRESS, bj_KEYEVENTKEY_DOWN)
    TriggerAddAction(gg_trg_Camera_Increase, function Trig_Camera_Increase_Actions)
endfunction
