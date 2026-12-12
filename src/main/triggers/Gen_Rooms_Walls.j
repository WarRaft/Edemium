trigger gg_trg_Gen_Rooms_Walls = null

function Trig_Gen_Rooms_Walls_Func002Func004A
    udg_RandomNumber = udg_RandomNumber + 1
endfunction




function Trig_Gen_Rooms_Walls_Func002A
    udg_D_Point2 = GetUnitLoc(GetEnumUnit())
    udg_D_PointOffset = OffsetLocation(udg_D_Point2, 400.00, 0)
    udg_RandomNumber = 0
    EnumDestructablesInCircleBJ(256.00, udg_D_PointOffset, function Trig_Gen_Rooms_Walls_Func002Func004A)
    if udg_RandomNumber == 0 then
        CreateDestructableLoc(udg_D_WallTierTypeRoom[3], udg_D_PointOffset, 0.00, 1.40, 0)
        SetDestructableOccluderHeight(bj_lastCreatedDestructable, 1.00)
    endif
    udg_RandomNumber = 0
    RemoveLocation(udg_D_PointOffset)
    udg_D_PointOffset = OffsetLocation(udg_D_Point2, 0.00, -400.00)
    EnumDestructablesInCircleBJ(256.00, udg_D_PointOffset, function Trig_Gen_Rooms_Walls_Func002Func004A)
    if udg_RandomNumber == 0 then
        CreateDestructableLoc(udg_D_WallTierTypeRoom[1], udg_D_PointOffset, 0.00, 1.40, 0)
    endif
    udg_RandomNumber = 0
    RemoveLocation(udg_D_PointOffset)
    udg_D_PointOffset = OffsetLocation(udg_D_Point2, -350.00, 0.00)
    EnumDestructablesInCircleBJ(256.00, udg_D_PointOffset, function Trig_Gen_Rooms_Walls_Func002Func004A)
    if udg_RandomNumber == 0 then
        CreateDestructableLoc(udg_D_WallTierTypeRoom[4], udg_D_PointOffset, 0.00, 1.40, 0)
        SetDestructableOccluderHeight(bj_lastCreatedDestructable, 1.00)
    endif
    udg_RandomNumber = 0
    RemoveLocation(udg_D_PointOffset)
    udg_D_PointOffset = OffsetLocation(udg_D_Point2, 0.00, 350.00)
    EnumDestructablesInCircleBJ(256.00, udg_D_PointOffset, function Trig_Gen_Rooms_Walls_Func002Func004A)
    if udg_RandomNumber == 0 then
        CreateDestructableLoc(udg_D_WallTierTypeRoom[2], udg_D_PointOffset, 0.00, 1.40, 0)
    endif
    RemoveLocation(udg_D_PointOffset)
    RemoveLocation(udg_D_Point2)
endfunction

function Trig_Gen_Rooms_Walls_Func004A
    if GetDestructableTypeId(GetEnumDestructable()) == 0x4230314A or GetDestructableTypeId(GetEnumDestructable()) == 0x42303151 or GetDestructableTypeId(GetEnumDestructable()) == 0x42303149 or GetDestructableTypeId(GetEnumDestructable()) == 0x42303152 or GetDestructableTypeId(GetEnumDestructable()) == 0x42303236 or GetDestructableTypeId(GetEnumDestructable()) == 0x42303237 or GetDestructableTypeId(GetEnumDestructable()) == 0x42303238 or GetDestructableTypeId(GetEnumDestructable()) == 0x42303239 then
        RemoveDestructable(GetEnumDestructable())
    endif
endfunction


function Trig_Gen_Rooms_Walls_Actions
    udg_D_Pick = GetUnitsOfTypeIdAll(0x68303054)
    ForGroupBJ(udg_D_Pick, function Trig_Gen_Rooms_Walls_Func002A)
    DestroyGroup(udg_D_Pick)
    EnumDestructablesInRect(gg_rct_Cell3_Delete_1, null, function Trig_Gen_Rooms_Walls_Func004A)
    EnumDestructablesInRect(gg_rct_Cell3_Delete_2, null, function Trig_Gen_Rooms_Walls_Func004A)
    ConditionalTriggerExecute(gg_trg_Gen_Rooms_Doors)
endfunction

function InitTrig_Gen_Rooms_Walls
    gg_trg_Gen_Rooms_Walls = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Rooms_Walls, function Trig_Gen_Rooms_Walls_Actions)
endfunction
