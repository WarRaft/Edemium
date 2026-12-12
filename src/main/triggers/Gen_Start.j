trigger gg_trg_Gen_Start = null

function Trig_Gen_Start_Func011A
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303131 then
        udg_D_Point1 = GetDestructableLoc(GetEnumDestructable())
        CreateNUnitsAtLocFacingLocBJ(1, 0x6830304C, Player(0), udg_D_Point1, GetUnitLoc(GetTriggerUnit()))
        RemoveLocation(udg_D_Point1)
    endif
endfunction

function Trig_Gen_Start_Actions
    DisableTrigger(gg_trg_Camera_Fix)
    udg_D_Point1 = GetRectCenter(gg_rct_Dungeon_Center)
    if GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) > 0.00 and GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) <= 5.00 then
        SetTerrainFogExBJ(0, 500.00, 8000.00, 0.50, 0.00, 50.00, 25.00)
        udg_D_DungeonTier = 1
        udg_D_WallTierType[1] = 0x42303232
        udg_D_WallTierType[2] = 0x42303235
        udg_D_WallTierType[3] = 0x42303233
        udg_D_WallTierType[4] = 0x42303234
        udg_D_WallTierTypeRoom[1] = 0x42303236
        udg_D_WallTierTypeRoom[2] = 0x42303237
        udg_D_WallTierTypeRoom[3] = 0x42303238
        udg_D_WallTierTypeRoom[4] = 0x42303239
        udg_D_WallTierTypeDoor[1] = 0x4230314D
        udg_D_WallTierTypeDoor[2] = 0x4230314F
        udg_D_WallTierTypeDoor[3] = 0x4230314E
        udg_D_WallTierTypeDoor[4] = 0x42303150
        udg_D_TextureType = 0x51647272
        udg_D_RoomDecorType[2] = 0x42303153
        udg_D_RoomDecorScale[2] = 1.00
        udg_D_RoomDecorType[3] = 0x42303154
        udg_D_RoomDecorScale[3] = 1.30
        udg_D_RoomDecorType[4] = 0x42303155
        udg_D_RoomDecorScale[4] = 1.80
        udg_D_RoomDecorType[7] = 0x42303157
        udg_D_RoomDecorScale[7] = 1.30
    else
        if GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) > 5.00 and GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) <= 10.00 then
            SetTerrainFogExBJ(0, 500.00, 8000.00, 0.50, 75.00, 50.00, 25.00)
            udg_D_DungeonTier = 2
            udg_D_WallTierType[1] = 0x42303243
            udg_D_WallTierType[2] = 0x42303244
            udg_D_WallTierType[3] = 0x42303241
            udg_D_WallTierType[4] = 0x42303242
            udg_D_WallTierTypeRoom[1] = 0x42303245
            udg_D_WallTierTypeRoom[2] = 0x42303246
            udg_D_WallTierTypeRoom[3] = 0x42303247
            udg_D_WallTierTypeRoom[4] = 0x42303248
            udg_D_WallTierTypeDoor[1] = 0x42303249
            udg_D_WallTierTypeDoor[2] = 0x4230324A
            udg_D_WallTierTypeDoor[3] = 0x4230324B
            udg_D_WallTierTypeDoor[4] = 0x4230324C
            udg_D_TextureType = 0x416C7664
            udg_D_RoomDecorType[2] = 0x42303332
            udg_D_RoomDecorScale[2] = 0.70
            udg_D_RoomDecorType[3] = 0x42303333
            udg_D_RoomDecorScale[3] = 1.30
            udg_D_RoomDecorType[4] = 0x42303335
            udg_D_RoomDecorScale[4] = 1.80
            udg_D_RoomDecorType[7] = 0x42303334
            udg_D_RoomDecorScale[7] = 1.40
        else
            if GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) > 10.00 and GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target) <= 15.00 then
                SetTerrainFogExBJ(0, 500.00, 8000.00, 0.50, 50.00, 0.00, 0.00)
                udg_D_DungeonTier = 3
                udg_D_WallTierType[1] = 0x42303255
                udg_D_WallTierType[2] = 0x42303256
                udg_D_WallTierType[3] = 0x42303251
                udg_D_WallTierType[4] = 0x42303252
                udg_D_WallTierTypeRoom[1] = 0x42303253
                udg_D_WallTierTypeRoom[2] = 0x42303254
                udg_D_WallTierTypeRoom[3] = 0x42303257
                udg_D_WallTierTypeRoom[4] = 0x42303258
                udg_D_WallTierTypeDoor[1] = 0x4230324D
                udg_D_WallTierTypeDoor[2] = 0x4230324E
                udg_D_WallTierTypeDoor[3] = 0x4230324F
                udg_D_WallTierTypeDoor[4] = 0x42303250
                udg_D_TextureType = 0x4762726B
                udg_D_RoomDecorType[2] = 0x42303336
                udg_D_RoomDecorScale[2] = 0.50
                udg_D_RoomDecorType[3] = 0x42303333
                udg_D_RoomDecorScale[3] = 1.30
                udg_D_RoomDecorType[4] = 0x42303338
                udg_D_RoomDecorScale[4] = 2.00
                udg_D_RoomDecorType[7] = 0x42303337
                udg_D_RoomDecorScale[7] = 2.00
            endif
        endif
    endif
    SuspendHeroXPBJ(false, udg_Arct)
    SetTerrainTypeBJ(udg_D_Point1, 0x4F616279, -1, 66, 1)
    RemoveLocation(udg_D_Point1)
    EnumDestructablesInRect(gg_rct_Dungeon, null, function Trig_Gen_Start_Func011A)
    udg_D_Point1 = GetRectCenter(gg_rct_Dungeon_Center)
    CreateNUnitsAtLoc(1, 0x6830304C, Player(0), udg_D_Point1, bj_UNIT_FACING)
    ClearTextMessagesBJ(bj_FORCE_ALL_PLAYERS)
    udg_D_Cell = bj_lastCreatedUnit
    RemoveLocation(udg_D_Point1)
    udg_D_Point1 = GetUnitLoc(udg_D_Cell)
    SetTerrainTypeBJ(udg_D_Point1, 0x58626C6D, -1, 4, 1)
    SetTerrainTypeBJ(udg_D_Point1, udg_D_TextureType, -1, 3, 1)
    RemoveLocation(udg_D_Point1)
    udg_D_Torches = 0
    udg_D_Chests = 0
    if udg_Tutorial[5] then
        udg_D_CreepsTotal = 42
        udg_D_Rooms = 42
        udg_D_ChestsMax = 4
    else
        udg_D_Rooms = 20 + R2I(GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target)) * 2
        udg_D_CreepsTotal = 20 + R2I(GetUnitStateSwap(UNIT_STATE_MANA, udg_EM_Target)) * 2
        udg_D_ChestsMax = GetRandomInt(2, 4)
    endif
    if udg_D_CreepsTotal > 75 then
        udg_D_CreepsTotal = 75
    endif
    if udg_D_Rooms > 64 then
        udg_D_Rooms = 64
    endif
    udg_D_Portals = 0
    udg_D_PortalLogic[2] = false
    ConditionalTriggerExecute(gg_trg_Gen_Cells)
endfunction

function InitTrig_Gen_Start
    gg_trg_Gen_Start = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Start, function Trig_Gen_Start_Actions)
endfunction
