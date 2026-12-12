trigger gg_trg_Map_Boss_Button = null

function Trig_Map_Boss_Button_Actions
    if GetClickedButton() == udg_MapBossButton[1] then
        udg_EM_BossRoom = true
        udg_EM_Bool = false
        udg_EM_Encounter = true
        udg_ARTInteger[4] = 0
        if udg_EM_BossEnterDialog == 1 then
            udg_EM_BossLevel = gg_unit_h00K_0105
            udg_EM_BossCreate[1] = true
            udg_EM_BossDead[1] = false
            SetPlayerStateBJ(Player(0), PLAYER_STATE_RESOURCE_LUMBER, GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_LUMBER) - 1)
            udg_D_CreepType[1] = 0x6E303034
            udg_D_CreepType[2] = 0x6E303030
            udg_D_CreepType[3] = 0x6E303035
            udg_D_CreepType[4] = 0x6E30304A
            udg_D_CreepType[5] = 0x6E30304B
            udg_CC_IngredientDrop = 3
            SetTerrainFogExBJ(0, 500.00, 10000.00, 0.50, 0.00, 100.00, 0.00)
            TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, udg_EM_BossUnit, "TRIGSTR_6462", gg_snd_HeroAlchemistYes2, "TRIGSTR_6463", bj_TIMETYPE_ADD, 0, false)
        else
            if udg_EM_BossEnterDialog == 2 then
                udg_EM_BossLevel = gg_unit_h00K_0123
                udg_EM_BossCreate[2] = true
                udg_EM_BossDead[2] = false
                SetPlayerStateBJ(Player(0), PLAYER_STATE_RESOURCE_LUMBER, GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_LUMBER) - 2)
                EnableTrigger(gg_trg_Boss_II_Phase_2_Init)
                udg_D_CreepType[1] = 0x6E30304E
                udg_D_CreepType[2] = 0x6E303043
                udg_D_CreepType[3] = 0x6E30304E
                udg_D_CreepType[4] = 0x6E303050
                udg_D_CreepType[5] = 0x6E303050
                udg_CC_IngredientDrop = 5
                SetTerrainFogExBJ(0, 1500.00, 6000.00, 0.50, 70.00, 50.00, 0.00)
                TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, udg_EM_BossUnit, "TRIGSTR_6460", gg_snd_O04Mannoroth38, "TRIGSTR_6461", bj_TIMETYPE_ADD, 0, false)
            else
                udg_EM_BossLevel = gg_unit_h00K_0142
                udg_EM_BossCreate[3] = true
                udg_EM_BossDead[3] = false
                SetPlayerStateBJ(Player(0), PLAYER_STATE_RESOURCE_LUMBER, GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_LUMBER) - 3)
                EnableTrigger(gg_trg_Boss_III_Portal_Use)
                udg_D_CreepType[1] = 0x6E303051
                udg_D_CreepType[2] = 0x6E303041
                udg_D_CreepType[3] = 0x6E303056
                udg_D_CreepType[4] = 0x6E303052
                udg_D_CreepType[5] = 0x6E303055
                udg_CC_IngredientDrop = 9
                SetTerrainFogExBJ(0, 1300.00, 5000.00, 0.50, 0.00, 0.00, 0.00)
            endif
        endif
        ConditionalTriggerExecute(gg_trg_Trees_Camera_Off)
        ConditionalTriggerExecute(gg_trg_Gen_Boss)
    endif
endfunction

function InitTrig_Map_Boss_Button
    gg_trg_Map_Boss_Button = CreateTrigger()
    TriggerRegisterDialogEvent(gg_trg_Map_Boss_Button, udg_MapBossDialog)
    TriggerAddAction(gg_trg_Map_Boss_Button, function Trig_Map_Boss_Button_Actions)
endfunction
