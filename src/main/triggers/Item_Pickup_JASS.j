integer udg_ItemPickup_Index = 0
integer udg_ItemPickup_Max = 0
rect array udg_ItemPickup_Rect
unit array udg_ItemPickup_Unit
timer udg_ItemPickup_Timer = null
trigger gg_trg_Item_Pickup_JASS = null

function ItemPickup_FilterItem takes unit picker, item whichItem returns boolean
    return GetItemType(GetFilterItem()) == ITEM_TYPE_POWERUP
endfunction

function ItemPickup_EnumItems
    item i = GetFilterItem()
    if GetWidgetLife(i) > 0.405 and ItemPickup_FilterItem(udg_ItemPickup_Unit[udg_ItemPickup_Index], i) then
        UnitAddItem(udg_Arct, i)
        SetUnitState(udg_Arct, UNIT_STATE_LIFE, GetUnitState(udg_Arct, UNIT_STATE_LIFE) + 10.00)
    endif
    if udg_ART[1] > 0 then
        udg_AbilityPower = I2R(udg_ART[1]) * 1.00
        SetUnitState(udg_Arct, UNIT_STATE_MANA, GetUnitState(udg_Arct, UNIT_STATE_MANA) + udg_AbilityPower)
    endif
endfunction

function ItemPickup_GetIndexByUnit takes unit whichUnit returns integer
    integer index = 0
    loop
        exitwhen index == udg_ItemPickup_Max
        if udg_ItemPickup_Unit[index] == whichUnit then
            return index
        endif
        index = index + 1
    endloop
    return-1
endfunction

function ItemPickup_Clear takes unit whichUnit
    integer index = ItemPickup_GetIndexByUnit(whichUnit)
    if index != -1 then
        udg_ItemPickup_Max = udg_ItemPickup_Max - 1
        udg_ItemPickup_Unit[index] = udg_ItemPickup_Unit[udg_ItemPickup_Max]
        udg_ItemPickup_Rect[index] = udg_ItemPickup_Rect[udg_ItemPickup_Max]
        RemoveRect(udg_ItemPickup_Rect[udg_ItemPickup_Max])
        udg_ItemPickup_Rect[udg_ItemPickup_Max] = null
        udg_ItemPickup_Unit[udg_ItemPickup_Max] = null
        if udg_ItemPickup_Max == 0 then
            PauseTimer(udg_ItemPickup_Timer)
        endif
    endif
endfunction

function ItemPickup_OnPeriodic
    integer index = 0
    loop
        exitwhen index == udg_ItemPickup_Max
        if GetUnitTypeId(udg_ItemPickup_Unit[index]) == 0 then
            ItemPickup_Clear(udg_ItemPickup_Unit[index])
        elseif not IsUnitType(udg_ItemPickup_Unit[index], UNIT_TYPE_DEAD) then
            MoveRectTo(udg_ItemPickup_Rect[index], GetUnitX(udg_ItemPickup_Unit[index]), GetUnitY(udg_ItemPickup_Unit[index]))
            udg_ItemPickup_Index = index
            EnumItemsInRect(udg_ItemPickup_Rect[index], null, function ItemPickup_EnumItems)
        endif
        index = index + 1
    endloop
endfunction

function ItemPickup_TriggerResponse
    ItemPickup_Clear(udg_ItemPickup__Unit)
    if not udg_ItemPickup__AddUnit or GetUnitTypeId(udg_ItemPickup__Unit) == 0 or udg_ItemPickup__Radius < 0.00 then
        return
    endif
    if udg_ItemPickup_Max == 0 then
        TimerStart(udg_ItemPickup_Timer, 0.2, true, function ItemPickup_OnPeriodic)
    endif
    udg_ItemPickup_Unit[udg_ItemPickup_Max] = udg_ItemPickup__Unit
    udg_ItemPickup_Rect[udg_ItemPickup_Max] = Rect(-udg_ItemPickup__Radius, -udg_ItemPickup__Radius, udg_ItemPickup__Radius, udg_ItemPickup__Radius)
    udg_ItemPickup_Max = udg_ItemPickup_Max + 1
endfunction

function InitTrig_Item_Pickup_JASS
    gg_trg_Item_Pickup_JASS = CreateTrigger()
    TriggerAddAction(gg_trg_Item_Pickup_JASS, function ItemPickup_TriggerResponse)
endfunction
