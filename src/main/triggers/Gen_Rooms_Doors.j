location udg_D_PointOffsetDoors = null
trigger gg_trg_Gen_Rooms_Doors = null





function Trig_Gen_Rooms_Doors_Func002Func009A
    udg_D_Point2 = GetUnitLoc(GetEnumUnit())
    if AngleBetweenPoints(udg_D_Point1, udg_D_Point2) == 180.00 then
        udg_D_PointOffset = OffsetLocation(udg_D_Point2, 400.00, 0)
        EnumDestructablesInCircleBJ(256.00, udg_D_PointOffset, function RemoveEnumDestructable)
        if GetRandomInt(1, 20) == 1 then
            CreateDestructableLoc(0x42303159, udg_D_PointOffset, 0.00, 1.60, 0)
        else
            CreateDestructableLoc(0x4230314C, udg_D_PointOffset, 0.00, 1.60, 0)
        endif
        udg_D_PointOffsetDoors = OffsetLocation(udg_D_PointOffset, 0.00, 150.00)
        CreateDestructableLoc(udg_D_WallTierTypeDoor[3], udg_D_PointOffsetDoors, 0.00, 1.40, 0)
        RemoveLocation(udg_D_PointOffsetDoors)
        udg_D_PointOffsetDoors = OffsetLocation(udg_D_PointOffset, 0.00, -200.00)
        CreateDestructableLoc(udg_D_WallTierTypeDoor[4], udg_D_PointOffsetDoors, 0.00, 1.39, 0)
        RemoveLocation(udg_D_PointOffsetDoors)
        RemoveLocation(udg_D_PointOffset)
    endif
    if AngleBetweenPoints(udg_D_Point1, udg_D_Point2) == 90.00 then
        udg_D_PointOffset = OffsetLocation(udg_D_Point2, 0.00, -400.00)
        EnumDestructablesInCircleBJ(256.00, udg_D_PointOffset, function RemoveEnumDestructable)
        if GetRandomInt(1, 20) == 1 then
            CreateDestructableLoc(0x4230315A, udg_D_PointOffset, 0.00, 1.60, 0)
        else
            CreateDestructableLoc(0x4230314B, udg_D_PointOffset, 0.00, 1.60, 0)
        endif
        udg_D_PointOffsetDoors = OffsetLocation(udg_D_PointOffset, 200.00, 0)
        CreateDestructableLoc(udg_D_WallTierTypeDoor[2], udg_D_PointOffsetDoors, 0.00, 1.40, 0)
        RemoveLocation(udg_D_PointOffsetDoors)
        udg_D_PointOffsetDoors = OffsetLocation(udg_D_PointOffset, -150.00, 0)
        CreateDestructableLoc(udg_D_WallTierTypeDoor[1], udg_D_PointOffsetDoors, 0.00, 1.39, 0)
        RemoveLocation(udg_D_PointOffsetDoors)
        RemoveLocation(udg_D_PointOffset)
    endif
    if AngleBetweenPoints(udg_D_Point1, udg_D_Point2) == 0.00 then
        udg_D_PointOffset = OffsetLocation(udg_D_Point2, -350.00, 0.00)
        EnumDestructablesInCircleBJ(256.00, udg_D_PointOffset, function RemoveEnumDestructable)
        if GetRandomInt(1, 20) == 1 then
            CreateDestructableLoc(0x42303159, udg_D_PointOffset, 0.00, 1.60, 0)
        else
            CreateDestructableLoc(0x4230314C, udg_D_PointOffset, 0.00, 1.60, 0)
        endif
        udg_D_PointOffsetDoors = OffsetLocation(udg_D_PointOffset, 0.00, 150.00)
        CreateDestructableLoc(udg_D_WallTierTypeDoor[3], udg_D_PointOffsetDoors, 0.00, 1.40, 0)
        RemoveLocation(udg_D_PointOffsetDoors)
        udg_D_PointOffsetDoors = OffsetLocation(udg_D_PointOffset, 0.00, -200.00)
        CreateDestructableLoc(udg_D_WallTierTypeDoor[4], udg_D_PointOffsetDoors, 0.00, 1.39, 0)
        RemoveLocation(udg_D_PointOffsetDoors)
        RemoveLocation(udg_D_PointOffset)
    endif
    if AngleBetweenPoints(udg_D_Point1, udg_D_Point2) == -90.00 then
        udg_D_PointOffset = OffsetLocation(udg_D_Point2, 0.00, 350.00)
        EnumDestructablesInCircleBJ(256.00, udg_D_PointOffset, function RemoveEnumDestructable)
        if GetRandomInt(1, 20) == 1 then
            CreateDestructableLoc(0x4230315A, udg_D_PointOffset, 0.00, 1.60, 0)
        else
            CreateDestructableLoc(0x4230314B, udg_D_PointOffset, 0.00, 1.60, 0)
        endif
        udg_D_PointOffsetDoors = OffsetLocation(udg_D_PointOffset, 200.00, 0)
        CreateDestructableLoc(udg_D_WallTierTypeDoor[2], udg_D_PointOffsetDoors, 0.00, 1.40, 0)
        RemoveLocation(udg_D_PointOffsetDoors)
        udg_D_PointOffsetDoors = OffsetLocation(udg_D_PointOffset, -150.00, 0)
        CreateDestructableLoc(udg_D_WallTierTypeDoor[1], udg_D_PointOffsetDoors, 0.00, 1.39, 0)
        RemoveLocation(udg_D_PointOffsetDoors)
        RemoveLocation(udg_D_PointOffset)
    endif
    RemoveLocation(udg_D_Point2)
endfunction

function Trig_Gen_Rooms_Doors_Func002A
    udg_D_Point1 = GetUnitLoc(GetEnumUnit())
    udg_D_Pick2 = GetUnitsInRangeOfLocMatching(800.00, GetUnitLoc(GetEnumUnit()), null)
    udg_D_Pick3 = GetUnitsOfTypeIdAll(0x6830304C)
    GroupRemoveGroup(udg_D_Pick3, udg_D_Pick2)
    DestroyGroup(udg_D_Pick3)
    udg_D_Pick3 = GetUnitsOfTypeIdAll(0x68303054)
    GroupRemoveGroup(udg_D_Pick3, udg_D_Pick2)
    DestroyGroup(udg_D_Pick3)
    ForGroupBJ(GetRandomSubGroup(1, udg_D_Pick2), function Trig_Gen_Rooms_Doors_Func002Func009A)
    RemoveLocation(udg_D_Point1)
    DestroyGroup(udg_D_Pick2)
endfunction

function Trig_Gen_Rooms_Doors_Actions
    udg_D_Pick = GetUnitsOfTypeIdAll(0x68303054)
    ForGroupBJ(udg_D_Pick, function Trig_Gen_Rooms_Doors_Func002A)
    DestroyGroup(udg_D_Pick)
    StartTimerBJ(udg_D_Timer, false, 0.10)
endfunction

function InitTrig_Gen_Rooms_Doors
    gg_trg_Gen_Rooms_Doors = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Rooms_Doors, function Trig_Gen_Rooms_Doors_Actions)
endfunction
