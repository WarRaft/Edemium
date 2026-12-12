trigger gg_trg_Game_Save = null

function Trig_Game_Save_Actions
    BlzEnableCursor(true)
    DialogDisplay(Player(0), udg_TeleportDialog, true)
    StartTimerBJ(udg_SaveTimer, false, 0.00)
endfunction

function InitTrig_Game_Save
    gg_trg_Game_Save = CreateTrigger()
    TriggerRegisterGameEvent(gg_trg_Game_Save, EVENT_GAME_SAVE)
    TriggerAddAction(gg_trg_Game_Save, function Trig_Game_Save_Actions)
endfunction
