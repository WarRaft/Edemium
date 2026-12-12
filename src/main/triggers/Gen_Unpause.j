trigger gg_trg_Gen_Unpause = null

function Trig_Gen_Unpause_Actions
    CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 3.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 100.00, 100.00, 100.00, 0.00)
    SetCameraFieldForPlayer(Player(0), CAMERA_FIELD_ANGLE_OF_ATTACK, 300.00, 0.00)
    SetCameraFieldForPlayer(Player(0), CAMERA_FIELD_TARGET_DISTANCE, 3500.00, 0.00)
    SetCameraFieldForPlayer(Player(0), CAMERA_FIELD_ROTATION, 90.00, 0.00)
    PanCameraToTimedLocForPlayer(Player(0), GetRectCenter(gg_rct_Dungeon_Center), 0)
    AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "Abilities\\Spells\\Human\\ReviveHuman\\ReviveHuman.mdl")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    udg_Transparent = 100.00
    EnableTrigger(gg_trg_Edemium_Transparent)
    StartTimerBJ(udg_PauseTimer, false, 3.00)
endfunction

function InitTrig_Gen_Unpause
    gg_trg_Gen_Unpause = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Gen_Unpause, udg_D_TimerFinal)
    TriggerAddAction(gg_trg_Gen_Unpause, function Trig_Gen_Unpause_Actions)
endfunction
