trigger gg_trg_Game_Save = null

function Trig_Game_Save_Actions
    BlzEnableCursor(true)
    DialogDisplayBJ(true, udg_TeleportDialog, Player(0))
    StartTimerBJ(udg_SaveTimer, false, 0.00)
endfunction

function InitTrig_Game_Save
    gg_trg_Game_Save = CreateTrigger()
    TriggerRegisterGameSavedEventBJ(gg_trg_Game_Save)
    TriggerAddAction(gg_trg_Game_Save, function Trig_Game_Save_Actions)
endfunction
