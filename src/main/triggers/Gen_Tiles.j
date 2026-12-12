trigger gg_trg_Gen_Tiles = null

function Trig_Gen_Tiles_Func003A
    udg_D_Point1 = GetUnitLoc(GetEnumUnit())
    if GetRandomInt(0, 100) >= 95 then
        if GetTerrainTypeBJ(udg_D_Point1) != 0x4F616279 then
            udg_RandomNumber = GetRandomInt(1, 2)
            CreateNUnitsAtLoc(1, 0x68303057, Player(1), udg_D_Point1, bj_UNIT_FACING)
            SetUnitVertexColorBJ(GetLastCreatedUnit(), 100, 100, 100, 100.00)
            if udg_RandomNumber == 1 then
                UnitAddAbilityBJ(0x41303051, GetLastCreatedUnit())
            else
                UnitAddAbilityBJ(0x41303052, GetLastCreatedUnit())
            endif
            GroupRemoveUnitSimple(GetEnumUnit(), udg_D_Pick)
        endif
    endif
    if GetUnitUserData(udg_EM_Target) == 74 then
        udg_RandomNumber = GetRandomInt(1, 2)
    else
        udg_RandomNumber = GetRandomInt(1, 3)
    endif
    if udg_D_DungeonTier == 1 and udg_RandomNumber == 1 then
        udg_Point = OffsetLocation(udg_D_Point1, GetRandomReal(0, 300.00), GetRandomReal(0, 300.00))
        if GetUnitUserData(udg_EM_Target) == 74 then
            udg_RandomNumber = GetRandomInt(3, 4)
        else
            udg_RandomNumber = GetRandomInt(1, 2)
        endif
        SetTerrainTypeBJ(udg_Point, 0x43706F73, -1, udg_RandomNumber, 0)
        RemoveLocation(udg_Point)
    endif
    if GetUnitUserData(udg_EM_Target) == 74 then
        udg_RandomNumber = GetRandomInt(1, 2)
    else
        udg_RandomNumber = GetRandomInt(1, 3)
    endif
    if udg_D_DungeonTier == 2 or udg_D_DungeonTier == 3 and udg_RandomNumber == 1 then
        udg_Point = OffsetLocation(udg_D_Point1, GetRandomReal(0, 300.00), GetRandomReal(0, 300.00))
        if GetUnitUserData(udg_EM_Target) == 74 then
            udg_RandomNumber = GetRandomInt(3, 4)
        else
            udg_RandomNumber = GetRandomInt(1, 2)
        endif
        SetTerrainTypeBJ(udg_Point, 0x446C6176, -1, udg_RandomNumber, 0)
        RemoveLocation(udg_Point)
    endif
    RemoveLocation(udg_D_Point1)
endfunction

function Trig_Gen_Tiles_Func006A
    udg_D_Point1 = GetUnitLoc(GetEnumUnit())
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = GetRandomInt(1, 3)
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_Point = OffsetLocation(udg_D_Point1, GetRandomReal(0, 300.00), GetRandomReal(0, 300.00))
        SetTerrainTypeBJ(udg_Point, 0x58626C6D, -1, 2, 0)
        RemoveLocation(udg_Point)
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    if GetRandomInt(0, 100) >= 50 then
        udg_Point = OffsetLocation(udg_D_Point1, GetRandomReal(0, 300.00), GetRandomReal(0, 300.00))
        SetTerrainTypeBJ(udg_Point, 0x43706F73, -1, 2, 0)
        RemoveLocation(udg_Point)
    endif
    RemoveLocation(udg_D_Point1)
endfunction

function Trig_Gen_Tiles_Actions
    udg_D_Pick = GetUnitsOfTypeIdAll(0x6830304D)
    GroupRemoveUnitSimple(udg_D_CellNumber[0], udg_D_Pick)
    ForGroupBJ(udg_D_Pick, function Trig_Gen_Tiles_Func003A)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsOfTypeIdAll(0x68303054)
    ForGroupBJ(udg_D_Pick, function Trig_Gen_Tiles_Func006A)
    DestroyGroup(udg_D_Pick)
    ConditionalTriggerExecute(gg_trg_Gen_Decor_Tiles)
endfunction

function InitTrig_Gen_Tiles
    gg_trg_Gen_Tiles = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Tiles, function Trig_Gen_Tiles_Actions)
endfunction
