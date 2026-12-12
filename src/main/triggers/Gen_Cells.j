unit udg_D_CellPrevious = null
trigger gg_trg_Gen_Cells = null

function Trig_Gen_Cells_Func001Func006Func003A
    udg_D_Cell = GetEnumUnit()
    if not udg_D_PortalLogic[2] then
        udg_D_Point1 = GetUnitLoc(udg_D_CellPrevious)
        CreateDestructableLoc(0x42303134, udg_D_Point1, GetRandomReal(0, 360), 1, 0)
        RemoveLocation(udg_D_Point1)
        udg_D_PortalLogic[2] = true
        udg_D_Portals = udg_D_Portals + 1
    endif
    udg_D_PortalLogic[1] = true
    DestroyGroup(udg_D_Pick)
    udg_D_Point1 = GetUnitLoc(udg_D_Cell)
    udg_D_Pick = GetUnitsInRangeOfLocMatching(800.00, udg_D_Point1, null)
    RemoveLocation(udg_D_Point1)
    GroupRemoveGroup(udg_D_Pick2, udg_D_Pick)
    GroupRemoveUnitSimple(udg_D_Cell, udg_D_Pick)
endfunction

function Trig_Gen_Cells_Func001Func007A
    udg_D_Cell = GetEnumUnit()
    udg_D_Point1 = GetUnitLoc(udg_D_Cell)
    CreateNUnitsAtLoc(1, 0x6830304D, Player(0), udg_D_Point1, bj_UNIT_FACING)
    udg_D_CellPrevious = bj_lastCreatedUnit
    udg_D_CellNumber[bj_forLoopAIndex] = bj_lastCreatedUnit
    SetTerrainTypeBJ(udg_D_Point1, 0x58626C6D, -1, 4, 1)
    SetTerrainTypeBJ(udg_D_Point1, udg_D_TextureType, -1, 3, 1)
    if udg_D_PortalLogic[1] then
        udg_D_PortalLogic[1] = false
        CreateDestructableLoc(0x42303134, udg_D_Point1, GetRandomReal(0, 360), 1, 0)
        udg_D_Portals = udg_D_Portals + 1
        RemoveLocation(udg_D_Point1)
    endif
endfunction

function Trig_Gen_Cells_Actions
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = udg_D_Rooms
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_D_Pick = GetUnitsInRangeOfLocMatching(800.00, GetUnitLoc(udg_D_Cell), null)
        udg_D_Pick2 = GetUnitsOfTypeIdAll(0x6830304D)
        GroupRemoveGroup(udg_D_Pick2, udg_D_Pick)
        GroupRemoveUnitSimple(udg_D_Cell, udg_D_Pick)
        RemoveUnit(udg_D_Cell)
        if CountUnitsInGroup(udg_D_Pick) == 0 then
            DestroyGroup(udg_D_Pick)
            udg_D_Pick = GetUnitsOfTypeIdAll(0x6830304C)
            ForGroupBJ(GetRandomSubGroup(1, udg_D_Pick), function Trig_Gen_Cells_Func001Func006Func003A)
        endif
        ForGroupBJ(GetRandomSubGroup(1, udg_D_Pick), function Trig_Gen_Cells_Func001Func007A)
        if bj_forLoopAIndex == udg_D_Rooms then
            udg_D_Point1 = GetUnitLoc(udg_D_Cell)
            if not udg_EM_BossCreate[1] and not udg_EM_BossCreate[2] and not udg_EM_BossCreate[3] and not udg_EM_BossCreate[4] then
                SetUnitPositionLoc(udg_D_Exit, udg_D_Point1)
            endif
            RemoveLocation(udg_D_Point1)
            RemoveUnit(udg_D_Cell)
            udg_D_Point1 = GetRectCenter(gg_rct_Dungeon_Center)
            CreateNUnitsAtLoc(1, 0x6830304D, Player(0), udg_D_Point1, bj_UNIT_FACING)
            udg_D_CellLast = bj_lastCreatedUnit
            RemoveLocation(udg_D_Point1)
            udg_D_CellNumber[0] = bj_lastCreatedUnit
            udg_D_Point1 = GetUnitLoc(udg_D_CellNumber[0])
            DestroyGroup(udg_D_Pick)
            StartTimerBJ(udg_D_Timer3, false, 0.10)
        endif
        DestroyGroup(udg_D_Pick)
        DestroyGroup(udg_D_Pick2)
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
endfunction

function InitTrig_Gen_Cells
    gg_trg_Gen_Cells = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Cells, function Trig_Gen_Cells_Actions)
endfunction
