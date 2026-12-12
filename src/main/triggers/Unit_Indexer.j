integer array udg_UnitIndexLock
integer array udg_UDexPrev
integer udg_UDexRecycle = 0
integer udg_UDexWasted = 0
integer udg_UDexGen = 0
trigger gg_trg_Unit_Indexer = null

function Trig_Unit_Indexer_Actions
    ExecuteFunc("InitializeUnitIndexer")
endfunction

function ClearUnitIndex
    if GetUnitUserData(udg_UDexUnits[udg_UDex]) == 0 then
        udg_UnitIndexLock[udg_UDex] = udg_UnitIndexLock[udg_UDex] - 1
        if udg_UnitIndexLock[udg_UDex] == 0 then
            udg_UDexNext[udg_UDexPrev[udg_UDex]] = udg_UDexNext[udg_UDex]
            udg_UDexPrev[udg_UDexNext[udg_UDex]] = udg_UDexPrev[udg_UDex]
            udg_UDexPrev[udg_UDex] = 0
            udg_UnitIndexEvent = 0.00
            udg_UnitIndexEvent = 2.00
            udg_UnitIndexEvent = 0.00
            udg_UDexUnits[udg_UDex] = null
            udg_UDexNext[udg_UDex] = udg_UDexRecycle
            udg_UDexRecycle = udg_UDex
        endif
    endif
endfunction

function IndexUnit returns boolean
    integer pdex = udg_UDex
    integer ndex
    if udg_UnitIndexerEnabled and GetUnitUserData(GetFilterUnit()) == 0 then
        udg_UDexWasted = udg_UDexWasted + 1
        if udg_UDexWasted == 15 then
            udg_UDexWasted = 0
            udg_UDex = udg_UDexNext[0]
            loop
                exitwhen udg_UDex == 0
                ndex = udg_UDexNext[udg_UDex]
                ClearUnitIndex()
                udg_UDex = ndex
            endloop
        endif
        if udg_UDexRecycle == 0 then
            udg_UDex = udg_UDexGen + 1
            udg_UDexGen = udg_UDex
        else
            udg_UDex = udg_UDexRecycle
            udg_UDexRecycle = udg_UDexNext[udg_UDex]
        endif
        udg_UDexUnits[udg_UDex] = GetFilterUnit()
        SetUnitUserData(udg_UDexUnits[udg_UDex], udg_UDex)
        udg_UDexPrev[udg_UDexNext[0]] = udg_UDex
        udg_UDexNext[udg_UDex] = udg_UDexNext[0]
        udg_UDexNext[0] = udg_UDex
        udg_UnitIndexLock[udg_UDex] = 1
        udg_UnitIndexEvent = 0.00
        udg_UnitIndexEvent = 1.00
        udg_UnitIndexEvent = 0.00
        udg_UDex = pdex
    endif
    return false
endfunction

function InitializeUnitIndexer
    integer i = 16
    boolexpr b = Filter(function IndexUnit)
    region re = CreateRegion()
    trigger t = GetTriggeringTrigger()
    rect r = GetWorldBounds()
    RegionAddRect(re, r)
    TriggerRegisterEnterRegion(t, re, b)
    TriggerClearActions(t)
    TriggerAddAction(t, function ClearUnitIndex)
    udg_UnitIndexerEnabled = true
    loop
        i = i - 1
        GroupEnumUnitsOfPlayer(bj_lastCreatedGroup, Player(i), b)
        exitwhen i == 0
    endloop
    RemoveRect(r)
    udg_UnitIndexEvent = 3.00
    udg_UnitIndexEvent = 0.00
endfunction

function InitTrig_Unit_Indexer
    gg_trg_Unit_Indexer = CreateTrigger()
    TriggerAddAction(gg_trg_Unit_Indexer, function Trig_Unit_Indexer_Actions)
endfunction
