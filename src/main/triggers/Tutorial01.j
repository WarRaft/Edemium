trigger gg_trg_Tutorial01 = null

function Trig_Tutorial01_Actions
    CinematicModeExBJ(false, bj_FORCE_ALL_PLAYERS, 999.00)
    TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, gg_unit_hrif_0000, "TRIGSTR_6543", gg_snd_1F, "TRIGSTR_6544", bj_TIMETYPE_ADD, 0.00, true)
    TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, gg_unit_hrif_0000, "TRIGSTR_6545", gg_snd_2F, "TRIGSTR_6546", bj_TIMETYPE_ADD, 0.00, true)
    CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 3.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 0, 0, 0, 0)
    CinematicModeExBJ(false, bj_FORCE_ALL_PLAYERS, 3.00)
    TriggerSleepAction(4.00)
    CameraSetSmoothingFactor(10.00)
    TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, gg_unit_hrif_0000, "TRIGSTR_6547", gg_snd_3F, "TRIGSTR_6548", bj_TIMETYPE_ADD, 0.00, true)
    TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, gg_unit_hrif_0000, "TRIGSTR_6549", gg_snd_4F, "TRIGSTR_6550", bj_TIMETYPE_ADD, 0.00, true)
    TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, gg_unit_H000_0004, "TRIGSTR_6551", gg_snd_4BF, "TRIGSTR_6552", bj_TIMETYPE_ADD, 0.00, true)
    TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, gg_unit_hrif_0000, "TRIGSTR_6553", gg_snd_5F, "TRIGSTR_6554", bj_TIMETYPE_ADD, 0.00, true)
    TriggerSleepAction(2.00)
    LeaderboardDisplay(udg_CO_ComboBoard, true)
    udg_Point = GetRandomLocInRect(gg_rct_Artefactorium_Spawn)
    CreateNUnitsAtLoc(1, udg_D_CreepType[5], Player(11), udg_Point, bj_UNIT_FACING)
    IssueTargetOrder( bj_lastCreatedUnit, "attack", udg_Arct )
    udg_TutorialCreep = bj_lastCreatedUnit
    AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Holy_Heal_Small.mdx")
    DestroyEffect(bj_lastCreatedEffect)
    CameraSetSmoothingFactor(0.00)
    RemoveLocation(udg_Point)
    DestroyTrigger(GetTriggeringTrigger())
endfunction

function InitTrig_Tutorial01
    gg_trg_Tutorial01 = CreateTrigger()
    DisableTrigger(gg_trg_Tutorial01)
    TriggerRegisterTimerEvent(gg_trg_Tutorial01, 3.00, false)
    TriggerAddAction(gg_trg_Tutorial01, function Trig_Tutorial01_Actions)
endfunction
