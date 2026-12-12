trigger gg_trg_Gen_Rooms = null

function Trig_Gen_Rooms_Func002A
    if GetRandomInt(1, 2) == 1 then
        udg_D_Pick2 = GetUnitsInRangeOfLocMatching(800.00, GetUnitLoc(GetEnumUnit()), null)
        udg_D_Pick3 = GetUnitsOfTypeIdAll(0x6830304D)
        GroupRemoveGroup(udg_D_Pick3, udg_D_Pick2)
        DestroyGroup(udg_D_Pick3)
        if CountUnitsInGroup(udg_D_Pick2) == 3 then
            udg_D_Point1 = GetUnitLoc(GetEnumUnit())
            RemoveUnit(GetEnumUnit())
            CreateNUnitsAtLoc(1, 0x68303054, Player(0), udg_D_Point1, bj_UNIT_FACING)
            SetTerrainTypeBJ(udg_D_Point1, 0x58626C6D, -1, 4, 1)
            SetTerrainTypeBJ(udg_D_Point1, udg_D_TextureType, -1, 3, 1)
            RemoveLocation(udg_D_Point1)
        endif
        DestroyGroup(udg_D_Pick2)
    endif
endfunction

function Trig_Gen_Rooms_Actions
    udg_D_Pick = GetUnitsOfTypeIdAll(0x6830304C)
    ForGroupBJ(udg_D_Pick, function Trig_Gen_Rooms_Func002A)
    DestroyGroup(udg_D_Pick)
    ConditionalTriggerExecute(gg_trg_Gen_Rooms_Walls)
endfunction

function InitTrig_Gen_Rooms
    gg_trg_Gen_Rooms = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Rooms, function Trig_Gen_Rooms_Actions)
endfunction
