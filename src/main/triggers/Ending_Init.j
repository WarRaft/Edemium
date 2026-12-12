trigger gg_trg_Ending_Init = null

function Trig_Ending_Init_Actions
    CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 2.00, "ReplaceableTextures\\CameraMasks\\White_mask.blp", 100.00, 100.00, 100.00, 20.00)
    DisableTrigger(gg_trg_Camera_Boss)
    EnableTrigger(gg_trg_Camera_Hero)
    SetUnitLifePercentBJ(udg_Arct, 100)
    SetUnitManaPercentBJ(udg_Arct, 100)
    StopMusic(true)
    UnitAddAbility(udg_Arct, 0x4176756C)
    DestroyLightning(udg_Boss3PortalEffect)
    DisableTrigger(gg_trg_Boss_III_Creep_Spawn)
    DisableTrigger(gg_trg_Boss_III_Portal_Use)
    DisableTrigger(gg_trg_Boss_III_Portal_Spawn)
    DisableTrigger(gg_trg_Boss_III_Portal_Abort)
    DisableTrigger(gg_trg_Boss_III_Portal_Timer)
    DisableTrigger(gg_trg_Boss_III_Puke_Rain_Init)
    DisableTrigger(gg_trg_Boss_III_Puke_Rain)
    ConditionalTriggerExecute(gg_trg_Boss_Units_Remove)
    udg_Point = GetRectCenter(gg_rct_Boss_3_Spawn)
    AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\BloodEX-Special-2.mdx")
    DestroyEffect(bj_lastCreatedEffect)
    RemoveLocation(udg_Point)
    TriggerSleepAction(5.00)
    udg_Point = GetUnitLoc(gg_unit_h00V_0029)
    AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Holy_Retribution.mdx")
    DestroyEffect(bj_lastCreatedEffect)
    RemoveLocation(udg_Point)
    TriggerSleepAction(0.80)
    ShowUnitShow(gg_unit_h00V_0029)
    UnitAddAbility(gg_unit_h00V_0029, 0x416C6F63)
    TriggerSleepAction(3.00)
    TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, gg_unit_h00V_0029, "TRIGSTR_6568", gg_snd_Edemor1, "TRIGSTR_6569", bj_TIMETYPE_ADD, 0.00, true)
    DialogClear(udg_EndingDialog)
    DialogSetMessage(udg_EndingDialog, "TRIGSTR_6573")
    DialogAddButtonBJ(udg_EndingDialog, "TRIGSTR_6570")
    udg_DialogButton[1] = bj_lastCreatedButton
    DialogAddButtonBJ(udg_EndingDialog, "TRIGSTR_6574")
    udg_DialogButton[2] = bj_lastCreatedButton
    DialogAddButtonBJ(udg_EndingDialog, "TRIGSTR_6575")
    udg_DialogButton[3] = bj_lastCreatedButton
    DialogAddButtonBJ(udg_EndingDialog, "TRIGSTR_6576")
    udg_DialogButton[4] = bj_lastCreatedButton
    DialogAddButtonBJ(udg_EndingDialog, "TRIGSTR_6577")
    udg_DialogButton[5] = bj_lastCreatedButton
    DialogAddButtonBJ(udg_EndingDialog, "TRIGSTR_6578")
    udg_DialogButton[6] = bj_lastCreatedButton
    BlzEnableCursor(true)
    DialogDisplay(Player(0), udg_EndingDialog, true)
    EnableTrigger(gg_trg_Ending_Dialogue_1)
    DestroyTrigger(GetTriggeringTrigger())
endfunction

function InitTrig_Ending_Init
    gg_trg_Ending_Init = CreateTrigger()
    TriggerAddAction(gg_trg_Ending_Init, function Trig_Ending_Init_Actions)
endfunction
