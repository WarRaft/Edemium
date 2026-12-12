trigger gg_trg_IG_Drop = null


function Trig_IG_Drop_Actions
    ClearTextMessagesBJ(GetPlayersAll())
    udg_IG_ItemValue[1] = S2I(SubStringBJ(I2S(GetItemUserData(GetManipulatedItem())), 1, 1))
    udg_IG_ItemValue[2] = S2I(SubStringBJ(I2S(GetItemUserData(GetManipulatedItem())), 2, 2))
    udg_IG_ItemValue[3] = S2I(SubStringBJ(I2S(GetItemUserData(GetManipulatedItem())), 3, 3))
    udg_IG_ItemValue[4] = S2I(SubStringBJ(I2S(GetItemUserData(GetManipulatedItem())), 4, 4))
    udg_IG_ItemValue[5] = S2I(SubStringBJ(I2S(GetItemUserData(GetManipulatedItem())), 5, 5))
    udg_IG_ItemValue[6] = S2I(SubStringBJ(I2S(GetItemUserData(GetManipulatedItem())), 6, 6))
    if GetItemLevel(GetManipulatedItem()) == 4 then
        udg_IG_ItemValue[7] = S2I(SubStringBJ(I2S(GetItemUserData(GetManipulatedItem())), 7, 7))
        udg_IG_ItemValue[8] = S2I(SubStringBJ(I2S(GetItemUserData(GetManipulatedItem())), 8, 8))
        udg_IG_ItemValue[9] = S2I(SubStringBJ(I2S(GetItemUserData(GetManipulatedItem())), 9, 9))
        if udg_IG_ItemValue[1] > 1 then
            ModifyHeroStat(bj_HEROSTAT_STR, GetManipulatingUnit(), bj_MODIFYMETHOD_SUB, udg_IG_ItemValue[1])
        endif
        if udg_IG_ItemValue[2] > 1 then
            ModifyHeroStat(bj_HEROSTAT_AGI, GetManipulatingUnit(), bj_MODIFYMETHOD_SUB, udg_IG_ItemValue[2])
        endif
        if udg_IG_ItemValue[3] > 1 then
            ModifyHeroStat(bj_HEROSTAT_INT, GetManipulatingUnit(), bj_MODIFYMETHOD_SUB, udg_IG_ItemValue[3])
        endif
        if udg_IG_ItemValue[4] > 1 then
            udg_ChanceBlock = udg_ChanceBlock - I2R(udg_IG_ItemValue[4])
            udg_ChanceBlockBase = udg_ChanceBlockBase - I2R(udg_IG_ItemValue[4])
            MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 2, "Шанс блока: " + (I2S(R2I(udg_ChanceBlock)) + "%"))
        endif
        if udg_IG_ItemValue[5] > 1 then
            udg_ChanceCrit = udg_ChanceCrit - I2R(udg_IG_ItemValue[5])
            udg_ChanceCritBase = udg_ChanceCritBase - I2R(udg_IG_ItemValue[5])
            MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 3, "Шанс разгрома: " + (I2S(R2I(udg_ChanceCrit)) + "%"))
        endif
        if udg_IG_ItemValue[6] > 1 then
            UnitRemoveAbilityBJ(udg_IG_ItemAT_HP_T[udg_IG_ItemValue[6]], GetManipulatingUnit())
        endif
        if udg_IG_ItemValue[7] > 1 then
            UnitRemoveAbilityBJ(udg_IG_ItemAT_MP[udg_IG_ItemValue[7]], GetManipulatingUnit())
        endif
        if udg_IG_ItemValue[8] > 1 then
            UnitRemoveAbilityBJ(udg_IG_ItemAT_REG[udg_IG_ItemValue[8]], GetManipulatingUnit())
        endif
        if udg_IG_ItemValue[9] > 1 then
            udg_IG_ItemEnchant[2] = 0
            UnitRemoveAbilityBJ(0x41303532, udg_Arct)
            UnitRemoveAbilityBJ(0x41303347, udg_Arct)
        endif
    else
        if GetItemLevel(GetManipulatedItem()) == 2 then
            if udg_IG_ItemValue[1] > 1 then
                UnitRemoveAbilityBJ(udg_IG_ItemAT_ATK_L[udg_IG_ItemValue[1]], GetManipulatingUnit())
            endif
            if udg_IG_ItemValue[2] > 1 then
                udg_ChanceCrit = udg_ChanceCrit - I2R(udg_IG_ItemValue[2])
                udg_ChanceCritBase = udg_ChanceCritBase - I2R(udg_IG_ItemValue[2])
                MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 3, "Шанс разгрома: " + (I2S(R2I(udg_ChanceCrit)) + "%"))
            endif
            if udg_IG_ItemValue[3] > 1 then
                UnitRemoveAbilityBJ(udg_IG_ItemAT_SPD[udg_IG_ItemValue[3]], GetManipulatingUnit())
            endif
            if udg_IG_ItemValue[4] > 1 then
                ModifyHeroStat(bj_HEROSTAT_AGI, GetManipulatingUnit(), bj_MODIFYMETHOD_SUB, udg_IG_ItemValue[4])
            endif
            if udg_IG_ItemValue[5] > 1 then
                UnitRemoveAbilityBJ(udg_IG_ItemModelW_L[udg_IG_ItemValue[5]], GetManipulatingUnit())
                udg_CO_LeftWeapon = false
            endif
            if udg_IG_ItemValue[6] > 1 then
                DestroyEffectBJ(udg_IG_ItemEnchantEffect[2])
                udg_IG_ItemEnchantInt[udg_IG_ItemValue[6]] = udg_IG_ItemEnchantInt[udg_IG_ItemValue[6]] - 1
            endif
        else
            if GetItemLevel(GetManipulatedItem()) == 1 then
                if udg_IG_ItemValue[1] > 1 then
                    UnitRemoveAbilityBJ(udg_IG_ItemAT_ATK_R[udg_IG_ItemValue[1]], GetManipulatingUnit())
                endif
                if udg_IG_ItemValue[2] > 1 then
                    udg_ChanceCrit = udg_ChanceCrit - I2R(udg_IG_ItemValue[2])
                    udg_ChanceCritBase = udg_ChanceCritBase - I2R(udg_IG_ItemValue[2])
                    MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 3, "Шанс разгрома: " + (I2S(R2I(udg_ChanceCrit)) + "%"))
                endif
                if udg_IG_ItemValue[3] > 1 then
                    UnitRemoveAbilityBJ(udg_IG_ItemAT_SPD[udg_IG_ItemValue[3]], GetManipulatingUnit())
                endif
                if udg_IG_ItemValue[4] > 1 then
                    ModifyHeroStat(bj_HEROSTAT_AGI, GetManipulatingUnit(), bj_MODIFYMETHOD_SUB, udg_IG_ItemValue[4])
                endif
                if udg_IG_ItemValue[5] > 1 then
                    UnitRemoveAbilityBJ(udg_IG_ItemModelW_R[udg_IG_ItemValue[5]], GetManipulatingUnit())
                endif
                if udg_IG_ItemValue[6] > 1 then
                    DestroyEffectBJ(udg_IG_ItemEnchantEffect[1])
                    udg_IG_ItemEnchantInt[udg_IG_ItemValue[6]] = udg_IG_ItemEnchantInt[udg_IG_ItemValue[6]] - 1
                endif
            else
                if GetItemLevel(GetManipulatedItem()) == 3 then
                    if udg_IG_ItemValue[1] > 1 then
                        UnitRemoveAbilityBJ(udg_IG_ItemAT_DEF[udg_IG_ItemValue[1]], GetManipulatingUnit())
                    endif
                    if udg_IG_ItemValue[2] > 1 then
                        udg_ChanceBlock = udg_ChanceBlock - I2R(udg_IG_ItemValue[2])
                        udg_ChanceBlockBase = udg_ChanceBlockBase - I2R(udg_IG_ItemValue[2])
                        MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 2, "Шанс блока: " + (I2S(R2I(udg_ChanceBlock)) + "%"))
                    endif
                    if udg_IG_ItemValue[3] > 1 then
                        UnitRemoveAbilityBJ(udg_IG_ItemAT_HP_A[udg_IG_ItemValue[3]], udg_Arct)
                    endif
                    if udg_IG_ItemValue[4] > 1 then
                        ModifyHeroStat(bj_HEROSTAT_STR, GetManipulatingUnit(), bj_MODIFYMETHOD_SUB, udg_IG_ItemValue[4])
                    endif
                    if udg_IG_ItemValue[5] > 1 then
                        UnitRemoveAbilityBJ(udg_IG_ItemModelA[udg_IG_ItemValue[5]], udg_Arct)
                        UnitRemoveAbilityBJ(udg_IG_ItemEffect_Helmet, udg_Arct)
                        UnitRemoveAbilityBJ(udg_IG_ItemEffect_Pauldrons, udg_Arct)
                    endif
                    if udg_IG_ItemValue[6] > 1 then
                        udg_IG_ItemEnchant[1] = 0
                        UnitRemoveAbilityBJ(0x4130334D, udg_Arct)
                    endif
                endif
            endif
        endif
    endif
endfunction

function InitTrig_IG_Drop
    gg_trg_IG_Drop = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_IG_Drop, gg_unit_H000_0004, EVENT_UNIT_DROP_ITEM)
    TriggerAddCondition(gg_trg_IG_Drop, Condition(function IsManipulatedItemCharged))
    TriggerAddAction(gg_trg_IG_Drop, function Trig_IG_Drop_Actions)
endfunction
