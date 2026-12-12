trigger gg_trg_Gen_Creeps_List = null

function Trig_Gen_Creeps_List_Actions
    if GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 2.00 then
        udg_D_CreepType[1] = 0x6E303032
        udg_D_CreepType[2] = 0x6E303030
        udg_D_CreepType[3] = 0x6E303033
        udg_D_CreepType[4] = 0x6E30304A
        udg_D_CreepType[5] = 0x6E30304A
        udg_CC_IngredientDrop = 2
        udg_IG_ItemLVL_Max = 4
    else
        if GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 3.00 then
            udg_D_CreepType[1] = 0x6E303030
            udg_D_CreepType[2] = 0x6E303031
            udg_D_CreepType[3] = 0x6E303035
            udg_D_CreepType[4] = 0x6E30304A
            udg_D_CreepType[5] = 0x6E30304A
            udg_CC_IngredientDrop = 3
            udg_IG_ItemLVL_Max = 4
        else
            if GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 4.00 then
                udg_D_CreepType[1] = 0x6E303030
                udg_D_CreepType[2] = 0x6E303031
                udg_D_CreepType[3] = 0x6E303035
                udg_D_CreepType[4] = 0x6E30304A
                udg_D_CreepType[5] = 0x6E30304B
                udg_CC_IngredientDrop = 3
                udg_IG_ItemLVL_Max = 4
            else
                if GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 5.00 then
                    udg_D_CreepType[1] = 0x6E303034
                    udg_D_CreepType[2] = 0x6E303031
                    udg_D_CreepType[3] = 0x6E303035
                    udg_D_CreepType[4] = 0x6E30304B
                    udg_D_CreepType[5] = 0x6E30304B
                    udg_CC_IngredientDrop = 3
                    udg_IG_ItemLVL_Max = 5
                else
                    if GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 6.00 then
                        udg_D_CreepType[1] = 0x6E303043
                        udg_D_CreepType[2] = 0x6E303043
                        udg_D_CreepType[3] = 0x6E30304E
                        udg_D_CreepType[4] = 0x6E303050
                        udg_D_CreepType[5] = 0x6E303050
                        udg_CC_IngredientDrop = 4
                        udg_IG_ItemLVL_Max = 5
                    else
                        if GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 7.00 then
                            udg_D_CreepType[1] = 0x6E303043
                            udg_D_CreepType[2] = 0x6E303059
                            udg_D_CreepType[3] = 0x6E30304E
                            udg_D_CreepType[4] = 0x6E303050
                            udg_D_CreepType[5] = 0x6E303050
                            udg_CC_IngredientDrop = 4
                            udg_IG_ItemLVL_Max = 6
                        else
                            if GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 8.00 then
                                udg_D_CreepType[1] = 0x6E303043
                                udg_D_CreepType[2] = 0x6E303059
                                udg_D_CreepType[3] = 0x6E30304E
                                udg_D_CreepType[4] = 0x6E303057
                                udg_D_CreepType[5] = 0x6E303050
                                udg_CC_IngredientDrop = 4
                                udg_IG_ItemLVL_Max = 6
                            else
                                if GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 9.00 then
                                    udg_D_CreepType[1] = 0x6E303043
                                    udg_D_CreepType[2] = 0x6E303059
                                    udg_D_CreepType[3] = 0x6E30304E
                                    udg_D_CreepType[4] = 0x6E303057
                                    udg_D_CreepType[5] = 0x6E30304F
                                    udg_CC_IngredientDrop = 5
                                    udg_IG_ItemLVL_Max = 7
                                else
                                    if GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 10.00 then
                                        udg_D_CreepType[1] = 0x6E303043
                                        udg_D_CreepType[2] = 0x6E303059
                                        udg_D_CreepType[3] = 0x6E30304E
                                        udg_D_CreepType[4] = 0x6E303057
                                        udg_D_CreepType[5] = 0x6E30304F
                                        udg_CC_IngredientDrop = 5
                                        udg_IG_ItemLVL_Max = 7
                                    else
                                        if GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 11.00 then
                                            udg_D_CreepType[1] = 0x6E303041
                                            udg_D_CreepType[2] = 0x6E303051
                                            udg_D_CreepType[3] = 0x6E303051
                                            udg_D_CreepType[4] = 0x6E30305A
                                            udg_D_CreepType[5] = 0x6E30305A
                                            udg_CC_IngredientDrop = 6
                                            udg_IG_ItemLVL_Max = 7
                                        else
                                            if GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 12.00 then
                                                udg_D_CreepType[1] = 0x6E303041
                                                udg_D_CreepType[2] = 0x6E303051
                                                udg_D_CreepType[3] = 0x6E303051
                                                udg_D_CreepType[4] = 0x6E303052
                                                udg_D_CreepType[5] = 0x6E30305A
                                                udg_CC_IngredientDrop = 6
                                                udg_IG_ItemLVL_Max = 8
                                            else
                                                if GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 13.00 then
                                                    udg_D_CreepType[1] = 0x6E303041
                                                    udg_D_CreepType[2] = 0x6E303051
                                                    udg_D_CreepType[3] = 0x6E303130
                                                    udg_D_CreepType[4] = 0x6E303052
                                                    udg_D_CreepType[5] = 0x6E30305A
                                                    udg_CC_IngredientDrop = 6
                                                    udg_IG_ItemLVL_Max = 8
                                                else
                                                    if GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 14.00 then
                                                        udg_D_CreepType[1] = 0x6E303041
                                                        udg_D_CreepType[2] = 0x6E303051
                                                        udg_D_CreepType[3] = 0x6E303130
                                                        udg_D_CreepType[4] = 0x6E303054
                                                        udg_D_CreepType[5] = 0x6E303052
                                                        udg_CC_IngredientDrop = 7
                                                        udg_IG_ItemLVL_Max = 8
                                                    else
                                                        if GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 15.00 then
                                                            udg_D_CreepType[1] = 0x6E303041
                                                            udg_D_CreepType[2] = 0x6E303051
                                                            udg_D_CreepType[3] = 0x6E303130
                                                            udg_D_CreepType[4] = 0x6E303054
                                                            udg_D_CreepType[5] = 0x6E303052
                                                            udg_CC_IngredientDrop = 7
                                                            udg_IG_ItemLVL_Max = 9
                                                        else
                                                            if GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 16.00 then
                                                                udg_D_CreepType[1] = 0x6E303041
                                                                udg_D_CreepType[2] = 0x6E303056
                                                                udg_D_CreepType[3] = 0x6E303130
                                                                udg_D_CreepType[4] = 0x6E303054
                                                                udg_D_CreepType[5] = 0x6E303052
                                                                udg_CC_IngredientDrop = 9
                                                                udg_IG_ItemLVL_Max = 9
                                                            else
                                                                if GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) == 17.00 then
                                                                    udg_D_CreepType[1] = 0x6E303041
                                                                    udg_D_CreepType[2] = 0x6E303056
                                                                    udg_D_CreepType[3] = 0x6E303130
                                                                    udg_D_CreepType[4] = 0x6E303054
                                                                    udg_D_CreepType[5] = 0x6E303055
                                                                    udg_CC_IngredientDrop = 9
                                                                    udg_IG_ItemLVL_Max = 9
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
        endif
    endif
    ConditionalTriggerExecute(gg_trg_Gen_Creeps)
endfunction

function InitTrig_Gen_Creeps_List
    gg_trg_Gen_Creeps_List = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Creeps_List, function Trig_Gen_Creeps_List_Actions)
endfunction
