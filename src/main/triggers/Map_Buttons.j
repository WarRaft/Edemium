integer udg_EM_Cost = 0
trigger gg_trg_Map_Buttons = null


function Trig_Map_Buttons_Actions
    if GetSpellAbilityId() == 0x4130345A then
        ClearTextMessagesBJ(GetPlayersAll())
        if udg_EM_EncounterChance < 75 then
            udg_EM_EncounterChance = udg_EM_EncounterChance + 4
        endif
        if GetRandomInt(1, 100) <= udg_EM_EncounterChance then
            UnitAddAbilityBJ(0x4130345A, GetTriggerUnit())
            udg_EM_Bool = false
            udg_EM_Encounter = true
            udg_EM_EncounterChance = -4
            ConditionalTriggerExecute(gg_trg_Map_Events)
        else
            udg_EM_Encounter = false
            udg_EM_Bool = true
        endif
    else
        if GetSpellAbilityId() == 0x4130354E then
            udg_D_Point1 = GetUnitLoc(udg_EM_Target)
            udg_D_Point2 = GetUnitLoc(udg_Target)
            udg_EM_Cost = R2I(DistanceBetweenPoints(udg_D_Point1, udg_D_Point2))
            udg_EM_Cost = udg_EM_Cost / 8
            udg_EM_Encounter = false
            if GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_GOLD) >= udg_EM_Cost then
                udg_EM_Bool = true
                SetPlayerStateBJ(Player(0), PLAYER_STATE_RESOURCE_GOLD, GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_GOLD) - udg_EM_Cost)
            else
                udg_EM_Bool = false
                UnitRemoveAbilityBJ(0x4130354E, GetTriggerUnit())
                UnitAddAbilityBJ(0x4130354E, GetTriggerUnit())
                ClearTextMessagesBJ(GetPlayersAll())
                DisplayTimedTextToForce(GetPlayersAll(), 1.00, "Понадобится Света: " + I2S(udg_EM_Cost))
            endif
        else
            if GetSpellAbilityId() == 0x4130354D then
                VolumeGroupSetVolumeBJ(SOUND_VOLUMEGROUP_FIRE, 100.00)
                udg_EM_BossRoom = false
                if GetUnitTypeId(GetTriggerUnit()) == 0x6830304B and SubStringBJ(I2S(GetUnitUserData(udg_EM_Target)), 1, 1) == "7" or GetUnitUserData(GetTriggerUnit()) == 8 or GetUnitUserData(GetTriggerUnit()) == 5 then
                    bj_forLoopAIndex = 1
                    bj_forLoopAIndexEnd = 4
                    loop
                        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                        udg_EM_BossDead[GetForLoopIndexA()] = true
                        bj_forLoopAIndex = bj_forLoopAIndex + 1
                    endloop
                    ConditionalTriggerExecute(gg_trg_Trees_Camera_Off)
                    ConditionalTriggerExecute(gg_trg_Gen_Start)
                else
                    if GetUnitUserData(GetTriggerUnit()) == 4 then
                        udg_EnchantingRoom = true
                        EnableTrigger(gg_trg_Escape_Dialog_Dummy)
                        EnableTrigger(gg_trg_Escape_Dialog)
                        ConditionalTriggerExecute(gg_trg_Trees_Camera_Off)
                        SetDayNightModels("Environment\\DNC\\DNCLordaeron\\DNCLordaeronTerrain\\DNCLordaeronTerrain.mdl", "Environment\\DNC\\DNCLordaeron\\DNCLordaeronUnit\\DNCLordaeronUnit.mdl")
                    else
                        if GetUnitUserData(GetTriggerUnit()) == 3 then
                            udg_OnkieRoom = true
                            EnableTrigger(gg_trg_Escape_Dialog_Dummy)
                            EnableTrigger(gg_trg_Escape_Dialog)
                            ConditionalTriggerExecute(gg_trg_Trees_Camera_Off)
                            SetDayNightModels("", "")
                        else
                            if GetUnitUserData(GetTriggerUnit()) == 2 then
                                udg_CS_Bool = true
                                CinematicFadeBJ(bj_CINEFADETYPE_FADEOUT, 0.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 0, 0, 0, 0)
                                ConditionalTriggerExecute(gg_trg_Trees_Camera_Off)
                                SetDayNightModels("", "")
                            else
                                if GetUnitUserData(GetTriggerUnit()) == 1 then
                                    if GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_LUMBER) > 0 then
                                        SetPlayerStateBJ(Player(0), PLAYER_STATE_RESOURCE_LUMBER, GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_LUMBER) - 1)
                                        udg_ER_Logic = true
                                        ConditionalTriggerExecute(gg_trg_Trees_Camera_Off)
                                        CinematicFadeBJ(bj_CINEFADETYPE_FADEOUT, 0.00, "ReplaceableTextures\\CameraMasks\\Black_mask.blp", 0, 0, 0, 0)
                                        ConditionalTriggerExecute(gg_trg_Edemor_Start)
                                    else
                                        ClearTextMessagesBJ(GetPlayersAll())
                                        DisplayTimedTextToForce(GetPlayersAll(), 1.00, "TRIGSTR_5280")
                                    endif
                                else
                                    if GetTriggerUnit() == gg_unit_h00K_0105 and GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_LUMBER) >= 1 then
                                        udg_EM_BossEnterDialog = 1
                                        DialogClearBJ(udg_MapBossDialog)
                                        DialogSetMessageBJ(udg_MapBossDialog, "TRIGSTR_6466")
                                        DialogAddButtonBJ(udg_MapBossDialog, "TRIGSTR_6469")
                                        udg_MapBossButton[1] = GetLastCreatedButtonBJ()
                                        DialogAddButtonBJ(udg_MapBossDialog, "TRIGSTR_6470")
                                        udg_MapBossButton[2] = GetLastCreatedButtonBJ()
                                        BlzEnableCursor(true)
                                        DialogDisplayBJ(true, udg_MapBossDialog, Player(0))
                                    else
                                        if GetTriggerUnit() == gg_unit_h00K_0123 and GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_LUMBER) >= 2 then
                                            udg_EM_BossEnterDialog = 2
                                            DialogClearBJ(udg_MapBossDialog)
                                            DialogSetMessageBJ(udg_MapBossDialog, "TRIGSTR_6472")
                                            DialogAddButtonBJ(udg_MapBossDialog, "TRIGSTR_6474")
                                            udg_MapBossButton[1] = GetLastCreatedButtonBJ()
                                            DialogAddButtonBJ(udg_MapBossDialog, "TRIGSTR_6475")
                                            udg_MapBossButton[2] = GetLastCreatedButtonBJ()
                                            BlzEnableCursor(true)
                                            DialogDisplayBJ(true, udg_MapBossDialog, Player(0))
                                        else
                                            if GetTriggerUnit() == gg_unit_h00K_0142 and GetPlayerState(Player(0), PLAYER_STATE_RESOURCE_LUMBER) >= 3 then
                                                udg_EM_BossEnterDialog = 3
                                                DialogClearBJ(udg_MapBossDialog)
                                                DialogSetMessageBJ(udg_MapBossDialog, "TRIGSTR_6478")
                                                DialogAddButtonBJ(udg_MapBossDialog, "TRIGSTR_6479")
                                                udg_MapBossButton[1] = GetLastCreatedButtonBJ()
                                                DialogAddButtonBJ(udg_MapBossDialog, "TRIGSTR_6480")
                                                udg_MapBossButton[2] = GetLastCreatedButtonBJ()
                                                BlzEnableCursor(true)
                                                DialogDisplayBJ(true, udg_MapBossDialog, Player(0))
                                            else
                                                ClearTextMessagesBJ(GetPlayersAll())
                                                if GetTriggerUnit() == gg_unit_h00K_0105 then
                                                    DisplayTimedTextToForce(GetPlayersAll(), 3.00, "TRIGSTR_6427")
                                                else
                                                    if GetTriggerUnit() == gg_unit_h00K_0123 then
                                                        DisplayTimedTextToForce(GetPlayersAll(), 3.00, "TRIGSTR_6426")
                                                    else
                                                        if GetTriggerUnit() == gg_unit_h00K_0142 then
                                                            DisplayTimedTextToForce(GetPlayersAll(), 3.00, "TRIGSTR_6425")
                                                        endif
                                                    endif
                                                endif
                                            endif
                                        endif
                                    endif
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
    if udg_EM_Bool then
        ConditionalTriggerExecute(gg_trg_Map_Move)
    endif
endfunction

function InitTrig_Map_Buttons
    gg_trg_Map_Buttons = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Map_Buttons, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Map_Buttons, Condition(function IsTriggerUnitEdemiumTower))
    TriggerAddAction(gg_trg_Map_Buttons, function Trig_Map_Buttons_Actions)
endfunction
