trigger gg_trg_Dungeon_Dark = null

function Trig_Dungeon_Dark_Actions
    DestroyTimerDialogBJ(udg_DungeonDarkTimerWindow)
    EnableTrigger(gg_trg_Dungeon_Dark_Periodic)
endfunction

function InitTrig_Dungeon_Dark
    gg_trg_Dungeon_Dark = CreateTrigger()
    DisableTrigger(gg_trg_Dungeon_Dark)
    TriggerRegisterTimerExpireEventBJ(gg_trg_Dungeon_Dark, udg_DungeonDarkTimer)
    TriggerAddAction(gg_trg_Dungeon_Dark, function Trig_Dungeon_Dark_Actions)
endfunction
