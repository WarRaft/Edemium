trigger gg_trg_Dungeon_Room_Leave = null

function Trig_Dungeon_Room_Leave_Conditions returns boolean
    return GetClickedButton() == udg_LeaveButton2
endfunction


function Trig_Dungeon_Room_Leave_Actions
    udg_EM_EncounterChance = 0
    udg_EnchantingRoom = false
    udg_OnkieRoom = false
    if udg_ER_Logic or udg_CS_Bool then
        udg_ER_Logic = false
        udg_CS_Bool = false
        udg_D_Pick = GetUnitsInRectMatching(gg_rct_Coliseum, null)
        GroupRemoveUnitSimple(gg_unit_n006_0028, udg_D_Pick)
        ForGroupBJ(udg_D_Pick, function RemoveEnumUnit)
        GroupClear(udg_D_Pick)
        DestroyGroup(udg_D_Pick)
        DisableTrigger(gg_trg_Keeper_Look)
        ConditionalTriggerExecute(gg_trg_Edemor_Exit)
    endif
    ConditionalTriggerExecute(gg_trg_Trees_Camera_Off)
    DisableTrigger(gg_trg_Escape_Dialog_Dummy)
    if udg_EX_LevelUp > 0 then
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = udg_EX_LevelUp
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            udg_RandomNumber = GetRandomInt(1, 3)
            if udg_RandomNumber == 1 then
                udg_Target = gg_unit_h012_0011
                ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
            else
                if udg_RandomNumber == 2 then
                    udg_Target = gg_unit_h012_0012
                    ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
                else
                    udg_Target = gg_unit_h012_0013
                    ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
                endif
            endif
            udg_AugmentValue = GetUnitUserData(udg_Target)
            udg_AugmentLevel[udg_AugmentValue] = udg_AugmentLevel[udg_AugmentValue] + 1
            udg_Point = GetUnitLoc(udg_Target)
            DestroyTextTag(udg_GiftText[udg_AugmentValue])
            CreateTextTagLocBJ(I2S(udg_AugmentLevel[udg_AugmentValue]), udg_Point, 150.00, 10, 100, 100, 100, 0)
            udg_GiftText[udg_AugmentValue] = bj_lastCreatedTextTag
            RemoveLocation(udg_Point)
            udg_AugmentPrice = udg_AugmentCost[udg_AugmentValue]
            udg_AugmentCost[udg_AugmentValue] = udg_AugmentCost[udg_AugmentValue] + 10
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
        udg_EX_LevelUp = 0
    endif
    ExecuteFunc("Autosave")
endfunction

function InitTrig_Dungeon_Room_Leave
    gg_trg_Dungeon_Room_Leave = CreateTrigger()
    TriggerRegisterDialogEvent(gg_trg_Dungeon_Room_Leave, udg_LeaveDialog)
    TriggerAddCondition(gg_trg_Dungeon_Room_Leave, Condition(function Trig_Dungeon_Room_Leave_Conditions))
    TriggerAddAction(gg_trg_Dungeon_Room_Leave, function Trig_Dungeon_Room_Leave_Actions)
endfunction
