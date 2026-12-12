trigger gg_trg_Gen_Hall_Walls = null

function Trig_Gen_Hall_Walls_Func002A
    udg_D_Point1 = GetUnitLoc(GetEnumUnit())
    udg_D_Pick2 = GetUnitsInRangeOfLocMatching(1200.00, udg_D_Point1, null)
    udg_D_Pick3 = GetUnitsOfTypeIdAll(0x68303054)
    GroupRemoveGroup(udg_D_Pick3, udg_D_Pick2)
    DestroyGroup(udg_D_Pick3)
    if CountUnitsInGroup(udg_D_Pick2) == 9 then
        udg_RandomNumber = GetRandomInt(1, 2)
        if udg_RandomNumber == 1 then
            udg_D_PointOffset = OffsetLocation(udg_D_Point1, 400.00, 0)
            CreateDestructableLoc(udg_D_WallTierType[2], udg_D_PointOffset, 0.00, 1.40, 0)
            RemoveLocation(udg_D_PointOffset)
        endif
        if udg_RandomNumber == 2 then
            udg_D_PointOffset = OffsetLocation(udg_D_Point1, 0.00, -400.00)
            CreateDestructableLoc(udg_D_WallTierType[4], udg_D_PointOffset, 0.00, 1.40, 0)
            RemoveLocation(udg_D_PointOffset)
        endif
    endif
    DestroyGroup(udg_D_Pick2)
    RemoveLocation(udg_D_Point1)
endfunction

function Trig_Gen_Hall_Walls_Actions
    udg_D_Pick = GetUnitsOfTypeIdAll(0x6830304D)
    ForGroupBJ(udg_D_Pick, function Trig_Gen_Hall_Walls_Func002A)
    DestroyGroup(udg_D_Pick)
    ConditionalTriggerExecute(gg_trg_Gen_Tiles)
endfunction

function InitTrig_Gen_Hall_Walls
    gg_trg_Gen_Hall_Walls = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Hall_Walls, function Trig_Gen_Hall_Walls_Actions)
endfunction
