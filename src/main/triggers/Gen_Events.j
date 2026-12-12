trigger gg_trg_Gen_Events = null

function Trig_Gen_Events_Func002Func001Func001Func005A
    udg_Point = GetUnitLoc(GetEnumUnit())
    CreateNUnitsAtLoc(1, 0x6E303048, Player(PLAYER_NEUTRAL_PASSIVE), udg_Point, bj_UNIT_FACING)
    SetUnitUserData(GetLastCreatedUnit(), 100)
    RemoveLocation(udg_Point)
endfunction

function Trig_Gen_Events_Func002Func001Func005A
    udg_Point = GetUnitLoc(GetEnumUnit())
    CreateNUnitsAtLoc(1, 0x6E303134, Player(PLAYER_NEUTRAL_PASSIVE), udg_Point, bj_UNIT_FACING)
    RemoveLocation(udg_Point)
endfunction

function Trig_Gen_Events_Actions
    if GetUnitUserData(udg_EM_Target) == 71 then
        SetDayNightModels("", "")
        SetTerrainFogExBJ(0, 0.00, 4000.00, 0.50, 0.00, 0.00, 0.00)
        StartTimerBJ(udg_DungeonDarkTimer, false, 120.00 + I2R(GetHeroStatBJ(bj_HEROSTAT_STR, udg_Arct, true)))
        CreateTimerDialogBJ(GetLastCreatedTimerBJ(), "TRIGSTR_6730")
        udg_DungeonDarkTimerWindow = GetLastCreatedTimerDialogBJ()
        EnableTrigger(gg_trg_Dungeon_Dark)
    else
        if GetUnitUserData(udg_EM_Target) == 72 then
            SetTerrainFogExBJ(0, 500.00, 8000.00, 0.50, 0.00, 100.00, 100.00)
            udg_UnitGroup = GetUnitsInRectOfPlayer(gg_rct_Dungeon_Camera, Player(11))
            ForGroupBJ(GetRandomSubGroup(GetRandomInt(5, 7), udg_UnitGroup), function Trig_Gen_Events_Func002Func001Func005A)
            StartTimerBJ(udg_DungeonColdTimer, false, 30)
            udg_DungeonColdLevel = 0
            ShowTextTagForceBJ(true, udg_DungeonColdText, bj_FORCE_PLAYER[0])
            EnableTrigger(gg_trg_Dungeon_Cold)
            EnableTrigger(gg_trg_Dungeon_Cold_Text)
            EnableTrigger(gg_trg_Dungeon_Cold_Hearth)
        else
            if GetUnitUserData(udg_EM_Target) == 73 then
                udg_UnitGroup = GetUnitsInRectOfPlayer(gg_rct_Dungeon_Camera, Player(11))
                ForGroupBJ(GetRandomSubGroup(GetRandomInt(4, 5), udg_UnitGroup), function Trig_Gen_Events_Func002Func001Func001Func005A)
                EnableTrigger(gg_trg_Dungeon_Battle_Portal)
            else
                if GetUnitUserData(udg_EM_Target) == 74 then
                    udg_DungeonDeadlyCleansing = 3
                    UnitAddAbilityBJ(0x41303348, udg_Arct)
                    EnableTrigger(gg_trg_Dungeon_Deadly)
                endif
            endif
        endif
    endif
    if GetHeroLevel(udg_Arct) == 3 then
        udg_EdemEventType = 1
    else
        udg_EdemEventType = 0
    endif
    if not udg_EdemEventBool[udg_EdemEventType] and udg_EdemEventType != 0 then
        EnableTrigger(gg_trg_Events_Elapsed)
    endif
endfunction

function InitTrig_Gen_Events
    gg_trg_Gen_Events = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Events, function Trig_Gen_Events_Actions)
endfunction
