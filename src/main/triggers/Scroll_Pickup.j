trigger gg_trg_Scroll_Pickup = null

function Trig_Scroll_Pickup_Actions
    if GetItemTypeId(GetManipulatedItem()) == 0x49303055 then
        UnitAddAbilityBJ(0x41303648, GetTriggerUnit())
        IssueTargetOrderBJ(GetTriggerUnit(), "lightningshield", GetTriggerUnit())
        RemoveItem(GetManipulatedItem())
    else
        if GetItemTypeId(GetManipulatedItem()) == 0x49303131 then
            UnitAddAbilityBJ(0x41303645, GetTriggerUnit())
            IssueTargetOrderBJ(GetTriggerUnit(), "unholyfrenzy", GetTriggerUnit())
            RemoveItem(GetManipulatedItem())
        else
            if GetItemTypeId(GetManipulatedItem()) == 0x49303143 then
                UnitAddAbilityBJ(0x41303646, GetTriggerUnit())
                IssueTargetOrderBJ(GetTriggerUnit(), "bloodlust", GetTriggerUnit())
                StartTimerBJ(udg_ScrollTimer, false, 40.00)
                EnableTrigger(gg_trg_Scroll_Periodic)
                RemoveItem(GetManipulatedItem())
            endif
        endif
    endif
endfunction

function InitTrig_Scroll_Pickup
    gg_trg_Scroll_Pickup = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Scroll_Pickup, gg_unit_H000_0004, EVENT_UNIT_PICKUP_ITEM)
    TriggerAddAction(gg_trg_Scroll_Pickup, function Trig_Scroll_Pickup_Actions)
endfunction
