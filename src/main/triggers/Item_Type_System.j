integer udg_ItemInt = 0
integer udg_Slot_Integer = 0
trigger gg_trg_Item_Type_System = null

function Trig_Item_Type_System_Conditions returns boolean
    return GetIssuedOrderIdBJ() != String2OrderIdBJ("creepheal") and GetItemType(GetOrderTargetItem()) == ITEM_TYPE_CHARGED
endfunction

function Trig_Item_Type_System_Actions
    if GetItemLevel(GetOrderTargetItem()) == 1 then
        udg_ItemInt = 0
        udg_Slot_Integer = 1
        loop
            exitwhen udg_Slot_Integer > 6
            if GetItemLevel(UnitItemInSlotBJ(GetTriggerUnit(), udg_Slot_Integer)) == 1 then
                udg_ItemInt = udg_ItemInt + 1
            endif
            udg_Slot_Integer = udg_Slot_Integer + 1
        endloop
        if udg_ItemInt > 0 then
            bj_forLoopAIndex = 1
            bj_forLoopAIndexEnd = 6
            loop
                exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                if GetItemLevel(UnitItemInSlotBJ(udg_Arct, GetForLoopIndexA())) == 1 then
                    UnitRemoveItemSwapped(UnitItemInSlotBJ(udg_Arct, GetForLoopIndexA()), udg_Arct)
                    UnitAddItemSwapped(GetOrderTargetItem(), udg_Arct)
                endif
                bj_forLoopAIndex = bj_forLoopAIndex + 1
            endloop
        endif
    else
        if GetItemLevel(GetOrderTargetItem()) == 2 then
            udg_ItemInt = 0
            udg_Slot_Integer = 1
            loop
                exitwhen udg_Slot_Integer > 6
                if GetItemLevel(UnitItemInSlotBJ(GetTriggerUnit(), udg_Slot_Integer)) == 2 then
                    udg_ItemInt = udg_ItemInt + 1
                endif
                udg_Slot_Integer = udg_Slot_Integer + 1
            endloop
            if udg_ItemInt > 0 then
                bj_forLoopAIndex = 1
                bj_forLoopAIndexEnd = 6
                loop
                    exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                    if GetItemLevel(UnitItemInSlotBJ(udg_Arct, GetForLoopIndexA())) == 2 then
                        UnitRemoveItemSwapped(UnitItemInSlotBJ(udg_Arct, GetForLoopIndexA()), udg_Arct)
                        UnitAddItemSwapped(GetOrderTargetItem(), udg_Arct)
                    endif
                    bj_forLoopAIndex = bj_forLoopAIndex + 1
                endloop
            endif
        else
            if GetItemLevel(GetOrderTargetItem()) == 3 then
                udg_ItemInt = 0
                udg_Slot_Integer = 1
                loop
                    exitwhen udg_Slot_Integer > 6
                    if GetItemLevel(UnitItemInSlotBJ(GetTriggerUnit(), udg_Slot_Integer)) == 3 then
                        udg_ItemInt = udg_ItemInt + 1
                    endif
                    udg_Slot_Integer = udg_Slot_Integer + 1
                endloop
                if udg_ItemInt > 0 then
                    bj_forLoopAIndex = 1
                    bj_forLoopAIndexEnd = 6
                    loop
                        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                        if GetItemLevel(UnitItemInSlotBJ(udg_Arct, GetForLoopIndexA())) == 3 then
                            UnitRemoveItemSwapped(UnitItemInSlotBJ(udg_Arct, GetForLoopIndexA()), udg_Arct)
                            UnitAddItemSwapped(GetOrderTargetItem(), udg_Arct)
                        endif
                        bj_forLoopAIndex = bj_forLoopAIndex + 1
                    endloop
                endif
            else
                if GetItemLevel(GetOrderTargetItem()) == 4 then
                    udg_ItemInt = 0
                    udg_Slot_Integer = 1
                    loop
                        exitwhen udg_Slot_Integer > 6
                        if GetItemLevel(UnitItemInSlotBJ(GetTriggerUnit(), udg_Slot_Integer)) == 4 then
                            udg_ItemInt = udg_ItemInt + 1
                        endif
                        udg_Slot_Integer = udg_Slot_Integer + 1
                    endloop
                    if udg_ItemInt > 0 then
                        bj_forLoopAIndex = 1
                        bj_forLoopAIndexEnd = 6
                        loop
                            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                            if GetItemLevel(UnitItemInSlotBJ(udg_Arct, GetForLoopIndexA())) == 4 then
                                UnitRemoveItemSwapped(UnitItemInSlotBJ(udg_Arct, GetForLoopIndexA()), udg_Arct)
                                UnitAddItemSwapped(GetOrderTargetItem(), udg_Arct)
                            endif
                            bj_forLoopAIndex = bj_forLoopAIndex + 1
                        endloop
                    endif
                endif
            endif
        endif
    endif
endfunction

function InitTrig_Item_Type_System
    gg_trg_Item_Type_System = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Item_Type_System, gg_unit_H000_0004, EVENT_UNIT_ISSUED_TARGET_ORDER)
    TriggerAddCondition(gg_trg_Item_Type_System, Condition(function Trig_Item_Type_System_Conditions))
    TriggerAddAction(gg_trg_Item_Type_System, function Trig_Item_Type_System_Actions)
endfunction
