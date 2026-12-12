trigger gg_trg_Core_Timer = null

function Trig_Core_Timer_Actions
    udg_ART[udg_CC_SecretNumber] = udg_ART[udg_CC_SecretNumber] + 1
    udg_QG_Count[8] = udg_QG_Count[8] + 1
    ConditionalTriggerExecute(gg_trg_QG_Change_Text)
    DestroyTextTagBJ(udg_CC_SecretLevel[udg_CC_SecretNumber])
    udg_Point = GetUnitLoc(udg_CC_SecretUnit[udg_CC_SecretNumber])
    CreateTextTagLocBJ(I2S(udg_ART[udg_CC_SecretNumber]), udg_Point, GetUnitFlyHeight(udg_CC_SecretUnit[udg_CC_SecretNumber]) + 40.00, 10, 100, 100, 100, 0)
    RemoveLocation(udg_Point)
    udg_CC_SecretLevel[udg_CC_SecretNumber] = GetLastCreatedTextTag()
    if udg_CC_SecretNumber == 7 then
        udg_ChanceCrit = udg_ChanceCrit + 1
        MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 3, "Шанс разгрома: " + (I2S(R2I(udg_ChanceCrit)) + "%"))
    endif
    if udg_CC_SecretNumber == 12 then
        udg_ChanceBlock = udg_ChanceBlock + 1
        MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 2, "Шанс блока: " + (I2S(R2I(udg_ChanceBlock)) + "%"))
    endif
    if udg_CC_SecretNumber == 16 then
        ModifyHeroStat(bj_HEROSTAT_STR, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
        ModifyHeroStat(bj_HEROSTAT_AGI, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
        ModifyHeroStat(bj_HEROSTAT_INT, udg_Arct, bj_MODIFYMETHOD_ADD, 1)
    endif
    ShowUnitShow(gg_unit_h00F_0003)
    DestroyEffectBJ(udg_CC_Effect)
    udg_Point = GetRectCenter(gg_rct_Core_Create)
    AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Holy_Heal_Small.mdx")
    DestroyEffectBJ(GetLastCreatedEffectBJ())
    RemoveLocation(udg_Point)
    udg_AutosaveBool = true
endfunction

function InitTrig_Core_Timer
    gg_trg_Core_Timer = CreateTrigger()
    TriggerRegisterTimerExpireEventBJ(gg_trg_Core_Timer, udg_CC_Timer)
    TriggerAddAction(gg_trg_Core_Timer, function Trig_Core_Timer_Actions)
endfunction
