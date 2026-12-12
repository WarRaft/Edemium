trigger gg_trg_Gen_Creeps = null

function Trig_Gen_Creeps_Func003002
    SetUnitUserData(GetEnumUnit(), 0)
endfunction

function Trig_Gen_Creeps_Func005Func002A
    udg_CO_CustomValue = udg_CO_CustomValue + 1
    udg_D_Point2 = GetUnitLoc(GetEnumUnit())
    udg_D_Point1 = OffsetLocation(udg_D_Point2, GetRandomReal(-300.00, 300.00), GetRandomReal(-300.00, 300.00))
    if udg_RandomNumber <= 50 then
        CreateNUnitsAtLoc(1, udg_D_CreepType[1], Player(11), udg_D_Point1, GetRandomReal(0, 360.00))
        SetUnitUserData(GetEnumUnit(), GetUnitUserData(GetEnumUnit()) + 1)
    endif
    if GetBooleanAnd(udg_RandomNumber > 50, udg_RandomNumber <= 91) then
        CreateNUnitsAtLoc(1, udg_D_CreepType[2], Player(11), udg_D_Point1, GetRandomReal(0, 360.00))
        SetUnitUserData(GetEnumUnit(), GetUnitUserData(GetEnumUnit()) + 1)
    endif
    if udg_RandomNumber > 91 then
        CreateNUnitsAtLoc(1, udg_D_CreepType[3], Player(11), udg_D_Point1, GetRandomReal(0, 360.00))
        SetUnitUserData(GetEnumUnit(), GetUnitUserData(GetEnumUnit()) + 1)
    endif
    if GetUnitUserData(GetEnumUnit()) == 2 then
        GroupRemoveUnitSimple(GetEnumUnit(), udg_D_Pick)
    endif
    SetUnitManaPercentBJ(GetLastCreatedUnit(), 100)
    SetUnitUserData(GetLastCreatedUnit(), udg_CO_CustomValue)
    UnitAddAbilityBJ(0x41303345, GetLastCreatedUnit())
    RemoveLocation(udg_D_Point1)
endfunction

function Trig_Gen_Creeps_Func008A
    udg_RandomNumber = GetRandomInt(4, 5)
    ReplaceUnitBJ(GetEnumUnit(), udg_D_CreepType[udg_RandomNumber], bj_UNIT_STATE_METHOD_RELATIVE)
    SetUnitOwner(GetLastReplacedUnitBJ(), Player(11), false)
    SetUnitManaPercentBJ(GetLastReplacedUnitBJ(), 100)
    if udg_D_CreepType[udg_RandomNumber] == 0x6E30304F then
        udg_Point = GetUnitLoc(GetLastReplacedUnitBJ())
        CreateNUnitsAtLoc(1, 0x68303039, Player(0), udg_Point, bj_UNIT_FACING)
        RemoveLocation(udg_Point)
        UnitAddAbilityBJ(0x4130315A, GetLastCreatedUnit())
        UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
        IssueTargetOrderBJ(GetLastCreatedUnit(), "firebolt", GetLastReplacedUnitBJ())
        SetUnitUserData(GetLastReplacedUnitBJ(), 70)
        SetUnitAnimation(GetLastReplacedUnitBJ(), "death")
    endif
endfunction

function Trig_Gen_Creeps_Func010Func001A
    udg_D_Point1 = GetUnitLoc(GetEnumUnit())
    CreateNUnitsAtLoc(1, 0x6E726174, Player(PLAYER_NEUTRAL_PASSIVE), udg_D_Point1, bj_UNIT_FACING)
    RemoveLocation(udg_D_Point1)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_D_Pick)
endfunction

function Trig_Gen_Creeps_Actions
    udg_D_Pick = GetUnitsOfTypeIdAll(0x6830304D)
    ForGroupBJ(udg_D_Pick, function Trig_Gen_Creeps_Func003002)
    GroupRemoveUnitSimple(udg_D_CellLast, udg_D_Pick)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = udg_D_CreepsTotal
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        udg_RandomNumber = GetRandomInt(1, 100)
        ForGroupBJ(GetRandomSubGroup(1, udg_D_Pick), function Trig_Gen_Creeps_Func005Func002A)
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    if not udg_EM_Encounter then
        if udg_D_Rooms < 45 then
            udg_RandomNumber = GetRandomInt(2, 4)
        else
            udg_RandomNumber = GetRandomInt(4, 6)
        endif
    else
        udg_RandomNumber = GetRandomInt(1, 2)
    endif
    ForGroupBJ(GetRandomSubGroup(udg_RandomNumber, udg_D_Pick), function Trig_Gen_Creeps_Func008A)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = GetRandomInt(5, 9)
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        ForGroupBJ(GetRandomSubGroup(1, udg_D_Pick), function Trig_Gen_Creeps_Func010Func001A)
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    DestroyGroup(udg_D_Pick)
    ConditionalTriggerExecute(gg_trg_Gen_Final)
endfunction

function InitTrig_Gen_Creeps
    gg_trg_Gen_Creeps = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Creeps, function Trig_Gen_Creeps_Actions)
endfunction
