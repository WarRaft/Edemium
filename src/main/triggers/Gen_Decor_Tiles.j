trigger gg_trg_Gen_Decor_Tiles = null

function Trig_Gen_Decor_Tiles_Func002Func002A
    udg_D_Point2 = GetUnitLoc(GetEnumUnit())
    udg_D_Point1 = OffsetLocation(udg_D_Point2, GetRandomReal(-300.00, 300.00), GetRandomReal(-300.00, 300.00))
    GroupRemoveUnitSimple(GetEnumUnit(), udg_D_Pick)
    if udg_RandomNumber == 1 then
        CreateDestructableLoc(0x42303056, udg_D_Point1, GetRandomReal(0, 360.00), 2.50, 0)
    else
        if udg_RandomNumber == 2 then
            CreateDestructableLoc(0x42303057, udg_D_Point1, GetRandomReal(0, 360.00), 2.50, 0)
        else
            if udg_RandomNumber == 3 then
                CreateDestructableLoc(0x42303058, udg_D_Point1, GetRandomReal(0, 360.00), 2.30, 0)
            else
                if udg_RandomNumber == 4 then
                    CreateDestructableLoc(0x42303059, udg_D_Point1, GetRandomReal(0, 360.00), 2.20, 0)
                else
                    if udg_RandomNumber == 5 then
                        CreateDestructableLoc(0x4230305A, udg_D_Point1, GetRandomReal(0, 360.00), 2.30, 0)
                    else
                        if udg_RandomNumber == 6 then
                            CreateDestructableLoc(0x4230304E, udg_D_Point1, GetRandomReal(0, 360.00), 1.00, 0)
                        else
                            if udg_RandomNumber == 7 then
                                CreateDestructableLoc(0x4230304F, udg_D_Point1, GetRandomReal(0, 360.00), 1.30, 0)
                            else
                                if udg_RandomNumber == 8 then
                                    CreateDestructableLoc(0x42303050, udg_D_Point1, GetRandomReal(0, 360.00), 1.30, 0)
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
    RemoveLocation(udg_D_Point1)
endfunction

function Trig_Gen_Decor_Tiles_Func004A
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303235 or GetDestructableTypeId(GetEnumDestructable()) == 0x42303244 or GetDestructableTypeId(GetEnumDestructable()) == 0x44546737 or GetDestructableTypeId(GetEnumDestructable()) == 0x42303256 then
        udg_D_WallType = 1
        udg_D_Point1 = GetDestructableLoc(GetEnumDestructable())
        udg_D_PointOffset = OffsetLocation(udg_D_Point1, 60.00, udg_Offset[GetRandomInt(1, 5)])
        RemoveLocation(udg_D_Point1)
        ConditionalTriggerExecute(gg_trg_Gen_Decor_Walls)
    else
        if GetDestructableTypeId(GetEnumDestructable()) == 0x42303234 or GetDestructableTypeId(GetEnumDestructable()) == 0x42303242 or GetDestructableTypeId(GetEnumDestructable()) == 0x44546735 or GetDestructableTypeId(GetEnumDestructable()) == 0x42303252 then
            udg_D_WallType = 2
            udg_D_Point1 = GetDestructableLoc(GetEnumDestructable())
            udg_D_PointOffset = OffsetLocation(udg_D_Point1, udg_Offset[GetRandomInt(1, 5)], -60.00)
            RemoveLocation(udg_D_Point1)
            ConditionalTriggerExecute(gg_trg_Gen_Decor_Walls)
        else
            if GetDestructableTypeId(GetEnumDestructable()) == 0x42303232 or GetDestructableTypeId(GetEnumDestructable()) == 0x42303243 or GetDestructableTypeId(GetEnumDestructable()) == 0x42303133 or GetDestructableTypeId(GetEnumDestructable()) == 0x42303255 then
                udg_D_WallType = 3
                udg_D_Point1 = GetDestructableLoc(GetEnumDestructable())
                udg_D_PointOffset = OffsetLocation(udg_D_Point1, -60.00, udg_Offset[GetRandomInt(1, 5)])
                RemoveLocation(udg_D_Point1)
                ConditionalTriggerExecute(gg_trg_Gen_Decor_Walls)
            else
                if GetDestructableTypeId(GetEnumDestructable()) == 0x42303233 or GetDestructableTypeId(GetEnumDestructable()) == 0x42303241 or GetDestructableTypeId(GetEnumDestructable()) == 0x42303132 or GetDestructableTypeId(GetEnumDestructable()) == 0x42303251 then
                    udg_D_WallType = 4
                    udg_D_Point1 = GetDestructableLoc(GetEnumDestructable())
                    udg_D_PointOffset = OffsetLocation(udg_D_Point1, udg_Offset[GetRandomInt(1, 5)], 60.00)
                    RemoveLocation(udg_D_Point1)
                    ConditionalTriggerExecute(gg_trg_Gen_Decor_Walls)
                else
                    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303238 or GetDestructableTypeId(GetEnumDestructable()) == 0x42303247 or GetDestructableTypeId(GetEnumDestructable()) == 0x42303149 or GetDestructableTypeId(GetEnumDestructable()) == 0x42303257 then
                        udg_D_WallType = 5
                        udg_D_Point1 = GetDestructableLoc(GetEnumDestructable())
                        udg_D_PointOffset = OffsetLocation(udg_D_Point1, -60.00, udg_Offset[GetRandomInt(2, 4)])
                        RemoveLocation(udg_D_Point1)
                        ConditionalTriggerExecute(gg_trg_Gen_Decor_Rooms)
                    else
                        if GetDestructableTypeId(GetEnumDestructable()) == 0x42303236 or GetDestructableTypeId(GetEnumDestructable()) == 0x42303245 or GetDestructableTypeId(GetEnumDestructable()) == 0x4230314A or GetDestructableTypeId(GetEnumDestructable()) == 0x42303253 then
                            udg_D_WallType = 6
                            udg_D_Point1 = GetDestructableLoc(GetEnumDestructable())
                            udg_D_PointOffset = OffsetLocation(udg_D_Point1, udg_Offset[GetRandomInt(2, 4)], 60.00)
                            RemoveLocation(udg_D_Point1)
                            ConditionalTriggerExecute(gg_trg_Gen_Decor_Rooms)
                        else
                            if GetDestructableTypeId(GetEnumDestructable()) == 0x42303239 or GetDestructableTypeId(GetEnumDestructable()) == 0x42303248 or GetDestructableTypeId(GetEnumDestructable()) == 0x42303152 or GetDestructableTypeId(GetEnumDestructable()) == 0x42303258 then
                                udg_D_WallType = 7
                                udg_D_Point1 = GetDestructableLoc(GetEnumDestructable())
                                udg_D_PointOffset = OffsetLocation(udg_D_Point1, 60.00, udg_Offset[GetRandomInt(2, 4)])
                                RemoveLocation(udg_D_Point1)
                                ConditionalTriggerExecute(gg_trg_Gen_Decor_Rooms)
                            else
                                if GetDestructableTypeId(GetEnumDestructable()) == 0x42303237 or GetDestructableTypeId(GetEnumDestructable()) == 0x42303246 or GetDestructableTypeId(GetEnumDestructable()) == 0x42303151 or GetDestructableTypeId(GetEnumDestructable()) == 0x42303254 then
                                    udg_D_WallType = 8
                                    udg_D_Point1 = GetDestructableLoc(GetEnumDestructable())
                                    udg_D_PointOffset = OffsetLocation(udg_D_Point1, udg_Offset[GetRandomInt(2, 4)], -60.00)
                                    RemoveLocation(udg_D_Point1)
                                    ConditionalTriggerExecute(gg_trg_Gen_Decor_Rooms)
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
endfunction

function Trig_Gen_Decor_Tiles_Actions
    udg_D_Pick = GetUnitsOfTypeIdAll(0x6830304D)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 30
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_RandomNumber = GetRandomInt(1, 8)
        ForGroupBJ(GetRandomSubGroup(1, udg_D_Pick), function Trig_Gen_Decor_Tiles_Func002Func002A)
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    DestroyGroup(udg_D_Pick)
    EnumDestructablesInRect(gg_rct_Dungeon, null, function Trig_Gen_Decor_Tiles_Func004A)
    ConditionalTriggerExecute(gg_trg_Gen_Creeps_List)
endfunction

function InitTrig_Gen_Decor_Tiles
    gg_trg_Gen_Decor_Tiles = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Decor_Tiles, function Trig_Gen_Decor_Tiles_Actions)
endfunction
