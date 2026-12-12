integer udg_D_Walls = 0
trigger gg_trg_Gen_Walls = null

function Trig_Gen_Walls_Func005Func009A
    if not (CountUnitsInGroup(udg_D_Pick) == 0) then
        udg_D_Point2 = GetUnitLoc(GetEnumUnit())
        if AngleBetweenPoints(udg_D_Point1, udg_D_Point2) == 180.00 then
            udg_D_PointOffset = OffsetLocation(udg_D_Point2, 400.00, 0)
            CreateDestructableLoc(udg_D_WallTierType[2], udg_D_PointOffset, 0.00, 1.40, 0)
            RemoveLocation(udg_D_PointOffset)
        endif
        if AngleBetweenPoints(udg_D_Point1, udg_D_Point2) == 90.00 then
            udg_D_PointOffset = OffsetLocation(udg_D_Point2, 0.00, -400.00)
            CreateDestructableLoc(udg_D_WallTierType[4], udg_D_PointOffset, 0.00, 1.40, 0)
            RemoveLocation(udg_D_PointOffset)
        endif
        if AngleBetweenPoints(udg_D_Point1, udg_D_Point2) == 0.00 then
            udg_D_PointOffset = OffsetLocation(udg_D_Point2, -350.00, 0.00)
            CreateDestructableLoc(udg_D_WallTierType[1], udg_D_PointOffset, 0.00, 1.40, 0)
            RemoveLocation(udg_D_PointOffset)
        endif
        if AngleBetweenPoints(udg_D_Point1, udg_D_Point2) == -90.00 then
            udg_D_PointOffset = OffsetLocation(udg_D_Point2, 0.00, 350.00)
            CreateDestructableLoc(udg_D_WallTierType[3], udg_D_PointOffset, 0.00, 1.40, 0)
            RemoveLocation(udg_D_PointOffset)
        endif
        RemoveLocation(udg_D_Point2)
    endif
endfunction


function Trig_Gen_Walls_Actions
    udg_D_Pick = GetUnitsOfTypeIdAll(0x6830304D)
    udg_D_Walls = CountUnitsInGroup(udg_D_Pick)
    DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "Ячеек: " + I2S(udg_D_Walls))
    DestroyGroup(udg_D_Pick)
    bj_forLoopBIndex = 0
    bj_forLoopBIndexEnd = udg_D_Rooms
    loop
        exitwhen bj_forLoopBIndex > bj_forLoopBIndexEnd
        udg_D_Pick = GetUnitsInRangeOfLocMatching(800.00, GetUnitLoc(udg_D_CellNumber[bj_forLoopBIndex]), null)
        udg_D_Pick2 = GetUnitsOfTypeIdAll(0x6830304D)
        udg_D_Point1 = GetUnitLoc(udg_D_CellNumber[bj_forLoopBIndex])
        GroupRemoveGroup(udg_D_Pick2, udg_D_Pick)
        DestroyGroup(udg_D_Pick2)
        udg_D_Pick2 = GetUnitsOfTypeIdAll(0x68303054)
        GroupRemoveGroup(udg_D_Pick2, udg_D_Pick)
        DestroyGroup(udg_D_Pick2)
        ForGroupBJ(udg_D_Pick, function Trig_Gen_Walls_Func005Func009A)
        RemoveUnit(GetEnumUnit())
        if bj_forLoopBIndex == udg_D_Rooms then
            udg_D_Pick = GetUnitsOfTypeIdAll(0x6830304C)
            ForGroupBJ(udg_D_Pick, function RemoveEnumUnit)
            DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 10.00, "Количество порталов: " + I2S(udg_D_Portals))
            DestroyGroup(udg_D_Pick)
            ConditionalTriggerExecute(gg_trg_Gen_Hall_Walls)
        endif
        RemoveLocation(udg_D_Point1)
        DestroyGroup(udg_D_Pick)
        bj_forLoopBIndex = bj_forLoopBIndex + 1
    endloop
endfunction

function InitTrig_Gen_Walls
    gg_trg_Gen_Walls = CreateTrigger()
    TriggerRegisterTimerExpireEvent(gg_trg_Gen_Walls, udg_D_Timer)
    TriggerAddAction(gg_trg_Gen_Walls, function Trig_Gen_Walls_Actions)
endfunction
