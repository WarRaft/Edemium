trigger gg_trg_Initialisation_Elapsed = null

function Trig_Initialisation_Elapsed_Func006A
    if GetUnitTypeId(GetEnumUnit()) == 0x6830304B then
        SetUnitUserData(GetEnumUnit(), 10)
        SetUnitVertexColorBJ(GetEnumUnit(), 100, 100, 100, 100.00)
    else
        if GetUnitTypeId(GetEnumUnit()) == 0x68303132 then
            AddItemToStockBJ(0x49303047, GetEnumUnit(), 1, 1)
            SetUnitVertexColorBJ(GetEnumUnit(), 100, 100, 100, 100.00)
            UnitAddAbilityBJ(0x416E6575, GetEnumUnit())
        else
            if GetUnitTypeId(GetEnumUnit()) == 0x68303036 then
                SetUnitVertexColorBJ(GetEnumUnit(), 100, 100, 100, 100.00)
                UnitAddAbilityBJ(0x416E6575, GetEnumUnit())
                UnitAddAbilityBJ(0x41303241, GetEnumUnit())
            endif
        endif
    endif
endfunction

function Trig_Initialisation_Elapsed_Func140A
    ShowUnitHide(GetEnumUnit())
    GroupAddUnitSimple(GetEnumUnit(), udg_SecretGroup)
endfunction

function Trig_Initialisation_Elapsed_Func144A
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303042 then
        ShowDestructableBJ(false, GetEnumDestructable())
    endif
endfunction

function Trig_Initialisation_Elapsed_Actions
    CreateLeaderboardBJ(bj_FORCE_PLAYER[0], "|cFFFFFFFFСерия ударов:|r |cFF449EFF" + I2S(udg_CO_Combo))
    udg_CO_ComboBoard = GetLastCreatedLeaderboard()
    LeaderboardDisplayBJ(false, GetLastCreatedLeaderboard())
    udg_UnitGroup = GetUnitsOfPlayerAll(Player(PLAYER_NEUTRAL_PASSIVE))
    GroupRemoveUnitSimple(gg_unit_h006_0035, udg_UnitGroup)
    ForGroupBJ(udg_UnitGroup, function Trig_Initialisation_Elapsed_Func006A)
    DestroyGroup(udg_UnitGroup)
    SetUnitUserData(gg_unit_h006_0081, 1)
    SetUnitUserData(gg_unit_h006_0075, 2)
    SetUnitUserData(gg_unit_h006_0077, 3)
    SetUnitUserData(gg_unit_h006_0079, 4)
    SetUnitUserData(gg_unit_h006_0082, 5)
    SetUnitUserData(gg_unit_h006_0076, 6)
    SetUnitUserData(gg_unit_h006_0078, 7)
    SetUnitUserData(gg_unit_h006_0080, 8)
    SetUnitUserData(gg_unit_h006_0071, 9)
    SetUnitUserData(gg_unit_h006_0069, 10)
    SetUnitUserData(gg_unit_h006_0073, 11)
    SetUnitUserData(gg_unit_h006_0067, 12)
    SetUnitLifeBJ(gg_unit_h00K_0095, 1.00)
    SetUnitLifeBJ(gg_unit_h00K_0097, 2.00)
    SetUnitLifeBJ(gg_unit_h00K_0096, 3.00)
    SetUnitLifeBJ(gg_unit_h00K_0098, 4.00)
    SetUnitLifeBJ(gg_unit_h00K_0101, 5.00)
    SetUnitLifeBJ(gg_unit_h00K_0099, 6.00)
    SetUnitLifeBJ(gg_unit_h00K_0103, 7.00)
    SetUnitLifeBJ(gg_unit_h00K_0152, 8.00)
    SetUnitLifeBJ(gg_unit_h00K_0154, 9.00)
    SetUnitLifeBJ(gg_unit_h00K_0149, 10.00)
    SetUnitLifeBJ(gg_unit_h00K_0105, 11.00)
    SetUnitLifeBJ(gg_unit_h00K_0148, 12.00)
    SetUnitLifeBJ(gg_unit_h00K_0151, 13.00)
    SetUnitLifeBJ(gg_unit_h00K_0107, 14.00)
    SetUnitLifeBJ(gg_unit_h00K_0102, 15.00)
    SetUnitLifeBJ(gg_unit_h00K_0108, 16.00)
    SetUnitLifeBJ(gg_unit_h00K_0109, 17.00)
    SetUnitLifeBJ(gg_unit_h00K_0112, 18.00)
    SetUnitLifeBJ(gg_unit_h00K_0115, 19.00)
    SetUnitLifeBJ(gg_unit_h00K_0114, 20.00)
    SetUnitLifeBJ(gg_unit_h00K_0111, 21.00)
    SetUnitLifeBJ(gg_unit_h00K_0110, 22.00)
    SetUnitLifeBJ(gg_unit_h00K_0116, 23.00)
    SetUnitLifeBJ(gg_unit_h00K_0121, 24.00)
    SetUnitLifeBJ(gg_unit_h00K_0126, 25.00)
    SetUnitLifeBJ(gg_unit_h00K_0118, 26.00)
    SetUnitLifeBJ(gg_unit_h00K_0122, 27.00)
    SetUnitLifeBJ(gg_unit_h00K_0147, 28.00)
    SetUnitLifeBJ(gg_unit_h00K_0113, 29.00)
    SetUnitLifeBJ(gg_unit_h00K_0120, 30.00)
    SetUnitLifeBJ(gg_unit_h00K_0125, 31.00)
    SetUnitLifeBJ(gg_unit_h00K_0124, 32.00)
    SetUnitLifeBJ(gg_unit_h00K_0127, 33.00)
    SetUnitLifeBJ(gg_unit_h00K_0150, 34.00)
    SetUnitLifeBJ(gg_unit_h00K_0123, 35.00)
    SetUnitLifeBJ(gg_unit_h00K_0129, 36.00)
    SetUnitLifeBJ(gg_unit_h00K_0128, 37.00)
    SetUnitLifeBJ(gg_unit_h00K_0130, 38.00)
    SetUnitLifeBJ(gg_unit_h00K_0133, 39.00)
    SetUnitLifeBJ(gg_unit_h00K_0132, 40.00)
    SetUnitLifeBJ(gg_unit_h00K_0134, 41.00)
    SetUnitLifeBJ(gg_unit_h00K_0131, 42.00)
    SetUnitLifeBJ(gg_unit_h00K_0135, 43.00)
    SetUnitLifeBJ(gg_unit_h00K_0104, 44.00)
    SetUnitLifeBJ(gg_unit_h00K_0117, 45.00)
    SetUnitLifeBJ(gg_unit_h00K_0119, 46.00)
    SetUnitLifeBJ(gg_unit_h00K_0136, 47.00)
    SetUnitLifeBJ(gg_unit_h00K_0139, 48.00)
    SetUnitLifeBJ(gg_unit_h00K_0138, 49.00)
    SetUnitLifeBJ(gg_unit_h00K_0140, 50.00)
    SetUnitLifeBJ(gg_unit_h00K_0144, 51.00)
    SetUnitLifeBJ(gg_unit_h00K_0145, 52.00)
    SetUnitLifeBJ(gg_unit_h00K_0146, 53.00)
    SetUnitLifeBJ(gg_unit_h00K_0141, 54.00)
    SetUnitLifeBJ(gg_unit_h00K_0143, 55.00)
    SetUnitLifeBJ(gg_unit_h00K_0106, 56.00)
    SetUnitLifeBJ(gg_unit_h00K_0155, 58.00)
    SetUnitLifeBJ(gg_unit_h00K_0153, 59.00)
    SetUnitLifeBJ(gg_unit_h00K_0142, 60.00)
    SetUnitUserData(gg_unit_h012_0012, 1)
    SetUnitUserData(gg_unit_h012_0011, 2)
    SetUnitUserData(gg_unit_h012_0013, 3)
    SetUnitUserData(gg_unit_h00Y_0005, 1)
    udg_CC_SecretUnit[1] = gg_unit_h00Y_0005
    SetUnitUserData(gg_unit_h00H_0002, 2)
    udg_CC_SecretUnit[2] = gg_unit_h00H_0002
    SetUnitUserData(gg_unit_h00Z_0007, 3)
    udg_CC_SecretUnit[3] = gg_unit_h00Z_0007
    SetUnitUserData(gg_unit_h011_0009, 4)
    udg_CC_SecretUnit[4] = gg_unit_h011_0009
    SetUnitUserData(gg_unit_h010_0008, 5)
    udg_CC_SecretUnit[5] = gg_unit_h010_0008
    SetUnitUserData(gg_unit_h002_0010, 6)
    udg_CC_SecretUnit[6] = gg_unit_h002_0010
    SetUnitUserData(gg_unit_h003_0014, 7)
    udg_CC_SecretUnit[7] = gg_unit_h003_0014
    SetUnitUserData(gg_unit_h00U_0015, 8)
    udg_CC_SecretUnit[8] = gg_unit_h00U_0015
    SetUnitUserData(gg_unit_h015_0016, 9)
    udg_CC_SecretUnit[9] = gg_unit_h015_0016
    SetUnitUserData(gg_unit_h016_0017, 10)
    udg_CC_SecretUnit[10] = gg_unit_h016_0017
    SetUnitUserData(gg_unit_h017_0018, 11)
    udg_CC_SecretUnit[11] = gg_unit_h017_0018
    SetUnitUserData(gg_unit_h018_0019, 12)
    udg_CC_SecretUnit[12] = gg_unit_h018_0019
    SetUnitUserData(gg_unit_h019_0020, 13)
    udg_CC_SecretUnit[13] = gg_unit_h019_0020
    SetUnitUserData(gg_unit_h01A_0021, 14)
    udg_CC_SecretUnit[14] = gg_unit_h01A_0021
    SetUnitUserData(gg_unit_h01B_0022, 15)
    udg_CC_SecretUnit[15] = gg_unit_h01B_0022
    SetUnitUserData(gg_unit_h01C_0023, 16)
    udg_CC_SecretUnit[16] = gg_unit_h01C_0023
    SetUnitUserData(gg_unit_h01D_0024, 17)
    udg_CC_SecretUnit[17] = gg_unit_h01D_0024
    SetUnitUserData(gg_unit_h01E_0025, 18)
    udg_CC_SecretUnit[18] = gg_unit_h01E_0025
    SetUnitUserData(gg_unit_h01F_0026, 19)
    udg_CC_SecretUnit[19] = gg_unit_h01F_0026
    SetUnitUserData(gg_unit_h01G_0027, 20)
    udg_CC_SecretUnit[20] = gg_unit_h01G_0027
    SetUnitVertexColorBJ(gg_unit_h001_0037, 100, 100, 100, 100.00)
    SetUnitVertexColorBJ(gg_unit_h00V_0063, 100, 100, 100, 100.00)
    SetUnitVertexColorBJ(gg_unit_h006_0035, 100, 100, 100, 100.00)
    SetUnitVertexColorBJ(gg_unit_h00F_0003, 100, 100, 100, 100.00)
    ShowUnitHide(gg_unit_h00V_0029)
    udg_RandomNumber = 0
    udg_UnitGroup = GetUnitsInRectOfPlayer(gg_rct_Secrets, Player(PLAYER_NEUTRAL_PASSIVE))
    ForGroupBJ(udg_UnitGroup, function Trig_Initialisation_Elapsed_Func140A)
    DestroyGroup(udg_UnitGroup)
    SetUnitVertexColorBJ(gg_unit_h007_0065, 100, 100, 100, 100.00)
    EnumDestructablesInRectAll(gg_rct_Abilities, function Trig_Initialisation_Elapsed_Func144A)
    EnableSelect(true, false)
    EnableMinimapFilterButtons(false, false)
    SetMusicVolumeBJ(100.00)
    VolumeGroupSetVolumeBJ(SOUND_VOLUMEGROUP_MUSIC, 100)
    CreateTextTagUnitBJ("TRIGSTR_6666", udg_Arct, 0.00, 11.00, 100, 100, 100, 0)
    udg_DungeonColdText = GetLastCreatedTextTag()
    ShowTextTagForceBJ(false, udg_DungeonColdText, bj_FORCE_PLAYER[0])
    ConditionalTriggerExecute(gg_trg_Music_Castle)
    DialogClearBJ(udg_InitDialog)
    DialogSetMessageBJ(udg_InitDialog, "TRIGSTR_6212")
    DialogAddButtonBJ(udg_InitDialog, "TRIGSTR_6213")
    udg_DialogButton[1] = GetLastCreatedButtonBJ()
    DialogAddButtonBJ(udg_InitDialog, "TRIGSTR_6214")
    udg_DialogButton[2] = GetLastCreatedButtonBJ()
    DialogAddButtonBJ(udg_InitDialog, "TRIGSTR_6215")
    udg_DialogButton[3] = GetLastCreatedButtonBJ()
    // A dialog in cinematic mode: the game draws no cursor.
    BlzEnableCursor(true)
    DialogDisplayBJ(true, udg_InitDialog, Player(0))
    DestroyTrigger(GetTriggeringTrigger())
endfunction

function InitTrig_Initialisation_Elapsed
    gg_trg_Initialisation_Elapsed = CreateTrigger()
    TriggerRegisterTimerEventSingle(gg_trg_Initialisation_Elapsed, 0.00)
    TriggerAddAction(gg_trg_Initialisation_Elapsed, function Trig_Initialisation_Elapsed_Actions)
endfunction
