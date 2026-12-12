trigger gg_trg_CodeGen_Other = null


function Trig_CodeGen_Other_Func005A
    SetUnitUserData(GetEnumUnit(), udg_EM_LevelCV[R2I(GetUnitState(GetEnumUnit(), UNIT_STATE_LIFE))])
    if udg_EM_LevelCV[R2I(GetUnitState(GetEnumUnit(), UNIT_STATE_LIFE))] == 8 then
        udg_Point = GetUnitLoc(GetEnumUnit())
        EnumDestructablesInCircleBJ(50.00, udg_Point, function RemoveEnumDestructable)
        AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Pearlescence.mdl")
        CreateDestructableLoc(0x42303139, udg_Point, 270.00, 12.00, 0)
        RemoveLocation(udg_Point)
    endif
    if udg_EM_LevelDiscovered[R2I(GetUnitState(GetEnumUnit(), UNIT_STATE_LIFE))] == 1 then
        udg_Target = GetEnumUnit()
        ConditionalTriggerExecute(gg_trg_CodeGen_Dungeon)
    endif
    if udg_EM_TargetCV == R2I(GetUnitState(GetEnumUnit(), UNIT_STATE_LIFE)) then
        udg_EM_Target = GetEnumUnit()
        udg_TargetPoint = GetUnitLoc(udg_EM_Target)
        CreateDestructableLoc(0x42303141, udg_TargetPoint, 0.00, 0.30, 0)
        udg_EM_Effect = bj_lastCreatedDestructable
        RemoveLocation(udg_TargetPoint)
    endif
endfunction

function Trig_CodeGen_Other_Func008Func002Func003A
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303136 then
        udg_Point = GetDestructableLoc(GetEnumDestructable())
        CreateDestructableLoc(0x42303146, udg_Point, 270.00, 12.00, 0)
        RemoveLocation(udg_Point)
        RemoveDestructable(GetEnumDestructable())
    endif
endfunction


function Trig_CodeGen_Other_Func029A
    udg_Target = GetEnumUnit()
    if udg_AS_Value[GetUnitUserData(GetEnumUnit())] > 0 then
        udg_Point = GetUnitLoc(udg_Target)
        CreateDestructableLoc(0x42303037, udg_Point, 0.00, 0.50, 0)
        RemoveLocation(udg_Point)
        if udg_AS_Value[GetUnitUserData(GetEnumUnit())] == 1 then
            udg_MagneticField[1] = bj_lastCreatedDestructable
            udg_AS_Logic[1] = true
            udg_AS_SeriesNumber = 1
            CreateTextTagUnitBJ("TRIGSTR_6487", udg_Target, 0, 15.00, 100, 100, 100, 0)
            udg_AS_TextNumber[1] = bj_lastCreatedTextTag
        else
            if udg_AS_Value[GetUnitUserData(GetEnumUnit())] == 2 then
                udg_MagneticField[2] = bj_lastCreatedDestructable
                udg_AS_Logic[2] = true
                udg_AS_SeriesNumber = 2
                CreateTextTagUnitBJ("TRIGSTR_6488", udg_Target, 0, 15.00, 100, 100, 100, 0)
                udg_AS_TextNumber[2] = bj_lastCreatedTextTag
            else
                if udg_AS_Value[GetUnitUserData(GetEnumUnit())] == 3 then
                    udg_MagneticField[3] = bj_lastCreatedDestructable
                    udg_AS_Logic[3] = true
                    udg_AS_SeriesNumber = 3
                    CreateTextTagUnitBJ("TRIGSTR_6489", udg_Target, 0, 15.00, 100, 100, 100, 0)
                    udg_AS_TextNumber[3] = bj_lastCreatedTextTag
                else
                    udg_MagneticField[4] = bj_lastCreatedDestructable
                    udg_AS_Logic[4] = true
                    udg_AS_SeriesNumber = 4
                    CreateTextTagUnitBJ("TRIGSTR_6490", udg_Target, 0, 15.00, 100, 100, 100, 0)
                    udg_AS_TextNumber[4] = bj_lastCreatedTextTag
                endif
            endif
        endif
        udg_AS_Effect[udg_AS_SeriesNumber] = GetUnitUserData(udg_Target)
        ConditionalTriggerExecute(gg_trg_Abilities_Remove)
    endif
endfunction

function Trig_CodeGen_Other_Actions
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 3
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_AugmentCost[bj_forLoopAIndex] = udg_AugmentLevel[bj_forLoopAIndex] * 10
        udg_AugmentCost[bj_forLoopAIndex] = udg_AugmentCost[bj_forLoopAIndex] + 50
        if bj_forLoopAIndex == 1 then
            ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_ADD, udg_AugmentLevel[1])
            udg_Point = GetUnitLoc(gg_unit_h012_0012)
        else
            if bj_forLoopAIndex == 2 then
                ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_ADD, udg_AugmentLevel[2])
                udg_Point = GetUnitLoc(gg_unit_h012_0011)
            else
                ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_ADD, udg_AugmentLevel[3])
                udg_Point = GetUnitLoc(gg_unit_h012_0013)
            endif
        endif
        CreateTextTagLocBJ(I2S(udg_AugmentLevel[bj_forLoopAIndex]), udg_Point, 150.00, 10, 100, 100, 100, 0)
        udg_GiftText[bj_forLoopAIndex] = bj_lastCreatedTextTag
        RemoveLocation(udg_Point)
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    udg_UnitGroup = GetUnitsInRectMatching(gg_rct_Tier_3_Camera, null)
    ForGroupBJ(udg_UnitGroup, function Trig_CodeGen_Other_Func005A)
    DestroyGroup(udg_UnitGroup)
    if udg_TierUnlocked == 2 then
        udg_Difficulty_Unlocked[1] = true
        udg_Difficulty_Unlocked[2] = true
        udg_Difficulty_Unlocked[3] = true
        udg_EM_Boss[1] = true
        udg_EM_Boss[2] = true
        EnumDestructablesInRect(gg_rct_Tier_3_Camera, null, function Trig_CodeGen_Other_Func008Func002Func003A)
    else
        if udg_TierUnlocked == 1 then
            udg_Difficulty_Unlocked[1] = true
            udg_EM_Boss[1] = true
            EnumDestructablesInRect(gg_rct_Tier_2_Camera, null, function Trig_CodeGen_Other_Func008Func002Func003A)
        endif
    endif
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 20
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        if udg_ART[bj_forLoopAIndex] > 0 then
            udg_Point = GetUnitLoc(udg_CC_SecretUnit[bj_forLoopAIndex])
            CreateTextTagLocBJ(I2S(udg_ART[bj_forLoopAIndex]), udg_Point, GetUnitFlyHeight(udg_CC_SecretUnit[bj_forLoopAIndex]) + 40.00, 10, 100, 100, 100, 0)
            RemoveLocation(udg_Point)
            udg_CC_SecretLevel[bj_forLoopAIndex] = bj_lastCreatedTextTag
            udg_CC_SecretUnlocked[bj_forLoopAIndex] = true
            ShowUnitShow(udg_CC_SecretUnit[bj_forLoopAIndex])
        else
            if udg_SecretUnlocked[bj_forLoopAIndex] == 1 then
                udg_CC_SecretUnlocked[bj_forLoopAIndex] = true
                ShowUnitShow(udg_CC_SecretUnit[bj_forLoopAIndex])
            else
                udg_CC_SecretUnlocked[bj_forLoopAIndex] = false
                ShowUnit(udg_CC_SecretUnit[bj_forLoopAIndex], false)
            endif
        endif
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    if udg_ART[7] > 0 then
        udg_ChanceCrit = udg_ChanceCrit + I2R(udg_ART[7])
    endif
    if udg_ART[12] > 0 then
        udg_ChanceBlock = udg_ChanceBlock + I2R(udg_ART[12])
    endif
    if udg_ART[16] > 0 then
        ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_ADD, udg_ART[16])
        ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_ADD, udg_ART[16])
        ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_ADD, udg_ART[16])
    endif
    if udg_AS_AbilityStudied[1] == 1 then
        udg_Target = gg_unit_h006_0081
        RemoveDestructable(gg_dest_B003_2936)
        ShowDestructable(gg_dest_B00B_1355, true)
        ConditionalTriggerExecute(gg_trg_CodeGen_Abilities)
    endif
    if udg_AS_AbilityStudied[2] == 1 then
        udg_Target = gg_unit_h006_0075
        RemoveDestructable(gg_dest_B003_2937)
        ShowDestructable(gg_dest_B00B_1357, true)
        ConditionalTriggerExecute(gg_trg_CodeGen_Abilities)
    endif
    if udg_AS_AbilityStudied[3] == 1 then
        udg_Target = gg_unit_h006_0077
        RemoveDestructable(gg_dest_B003_2939)
        ShowDestructable(gg_dest_B00B_1354, true)
        ConditionalTriggerExecute(gg_trg_CodeGen_Abilities)
    endif
    if udg_AS_AbilityStudied[4] == 1 then
        udg_Target = gg_unit_h006_0079
        RemoveDestructable(gg_dest_B003_2941)
        ShowDestructable(gg_dest_B00B_1356, true)
        ConditionalTriggerExecute(gg_trg_CodeGen_Abilities)
    endif
    if udg_AS_AbilityStudied[5] == 1 then
        udg_Target = gg_unit_h006_0082
        RemoveDestructable(gg_dest_B003_2935)
        ShowDestructable(gg_dest_B00B_1366, true)
        ConditionalTriggerExecute(gg_trg_CodeGen_Abilities)
    endif
    if udg_AS_AbilityStudied[6] == 1 then
        udg_Target = gg_unit_h006_0076
        RemoveDestructable(gg_dest_B003_2938)
        ShowDestructable(gg_dest_B00B_1367, true)
        ConditionalTriggerExecute(gg_trg_CodeGen_Abilities)
    endif
    if udg_AS_AbilityStudied[7] == 1 then
        udg_Target = gg_unit_h006_0078
        RemoveDestructable(gg_dest_B003_2940)
        ShowDestructable(gg_dest_B00B_1389, true)
        ConditionalTriggerExecute(gg_trg_CodeGen_Abilities)
    endif
    if udg_AS_AbilityStudied[8] == 1 then
        udg_Target = gg_unit_h006_0080
        RemoveDestructable(gg_dest_B003_2942)
        ShowDestructable(gg_dest_B00B_1390, true)
        ConditionalTriggerExecute(gg_trg_CodeGen_Abilities)
    endif
    if udg_AS_AbilityStudied[9] == 1 then
        udg_Target = gg_unit_h006_0071
        RemoveDestructable(gg_dest_B003_2928)
        ShowDestructable(gg_dest_B00B_1359, true)
        ConditionalTriggerExecute(gg_trg_CodeGen_Abilities)
    endif
    if udg_AS_AbilityStudied[10] == 1 then
        udg_Target = gg_unit_h006_0069
        RemoveDestructable(gg_dest_B003_2929)
        ShowDestructable(gg_dest_B00B_1362, true)
        ConditionalTriggerExecute(gg_trg_CodeGen_Abilities)
    endif
    if udg_AS_AbilityStudied[11] == 1 then
        udg_Target = gg_unit_h006_0073
        RemoveDestructable(gg_dest_B003_2932)
        ShowDestructable(gg_dest_B00B_1361, true)
        ConditionalTriggerExecute(gg_trg_CodeGen_Abilities)
    endif
    if udg_AS_AbilityStudied[12] == 1 then
        udg_Target = gg_unit_h006_0067
        RemoveDestructable(gg_dest_B003_2930)
        ShowDestructable(gg_dest_B00B_1360, true)
        ConditionalTriggerExecute(gg_trg_CodeGen_Abilities)
    endif
    udg_UnitGroup = GetUnitsInRectMatching(gg_rct_Abilities, null)
    ForGroupBJ(udg_UnitGroup, function Trig_CodeGen_Other_Func029A)
    DestroyGroup(udg_UnitGroup)
    DestroyTrigger(GetTriggeringTrigger())
endfunction

function InitTrig_CodeGen_Other
    gg_trg_CodeGen_Other = CreateTrigger()
    TriggerAddAction(gg_trg_CodeGen_Other, function Trig_CodeGen_Other_Actions)
endfunction
