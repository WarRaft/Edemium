integer udg_DamageBlockingAbility = 0
integer udg_DamageTypeSpell = 0
integer udg_DamageTypeDOT = 0
integer udg_DamageTypeRanged = 0
integer udg_DmgEvN = 0
unit array udg_DmgEvStack
real udg_DamageEventPrevAmt = 0
boolean udg_DamageEventExplodesUnit = false
real udg_DamageEvent = 0
real udg_DmgEvLife = 0
trigger udg_DamageEventTrigger = null
integer udg_DmgTypPrev = 0
integer udg_DamageEventType = 0
boolean array udg_UnitDamageRegistered
integer udg_DamageEventsWasted = 0
timer udg_DmgEvTimer = null
trigger gg_trg_Damage_Engine = null

function Trig_Damage_Engine_Actions
    udg_DamageBlockingAbility = 0x41303032
    udg_DamageTypeSpell = 1
    udg_DamageTypeDOT = 2
    udg_DamageTypeRanged = 3
    ExecuteFunc("InitDamageEvent")
endfunction

function DmgEvRemoveAbilities
    real r
    loop
        udg_DmgEvN = udg_DmgEvN - 1
        r = GetWidgetLife(udg_DmgEvStack[udg_DmgEvN])
        UnitRemoveAbilityBJ(udg_DamageBlockingAbility, udg_DmgEvStack[udg_DmgEvN])
        SetWidgetLife(udg_DmgEvStack[udg_DmgEvN], r)
        udg_DmgEvStack[udg_DmgEvN] = null
        exitwhen udg_DmgEvN == 0
    endloop
endfunction

function DmgEvSetVars
    udg_DamageEventAmount = GetEventDamage()
    udg_DamageEventSource = GetEventDamageSource()
    udg_DamageEventTarget = GetTriggerUnit()
endfunction

function FireDmgEv
    boolean b = GetUnitAbilityLevel(udg_DamageEventTarget, udg_DamageBlockingAbility) > 0
    real life = 0
    real pain = 0
    if b then
        life = GetWidgetLife(udg_DamageEventTarget)
        UnitRemoveAbilityBJ(udg_DamageBlockingAbility, udg_DamageEventTarget)
        SetWidgetLife(udg_DamageEventTarget, life)
        pain = GetWidgetLife(udg_DamageEventTarget)
    endif
    udg_DamageEventPrevAmt = udg_DamageEventAmount
    udg_DamageEventExplodesUnit = false
    udg_DamageEventOverride = false
    if udg_DamageEventAmount == 0.00 then
        udg_DamageEvent = 2.00
    else
        udg_DamageModifierEvent = 1.00
        udg_DamageEvent = 1.00
    endif
    if b then
        UnitAddAbilityBJ(udg_DamageBlockingAbility, udg_DamageEventTarget)
        SetWidgetLife(udg_DamageEventTarget, life + GetWidgetLife(udg_DamageEventTarget) - pain)
    endif
    if udg_DamageEventAmount != udg_DamageEventPrevAmt then
        udg_DmgEvLife = GetUnitStateSwap(UNIT_STATE_LIFE, udg_DamageEventTarget) + (udg_DamageEventPrevAmt - udg_DamageEventAmount)
        if udg_DamageEventAmount > udg_DamageEventPrevAmt then
            SetUnitLifeBJ(udg_DamageEventTarget, RMaxBJ(0.41, udg_DmgEvLife))
            if udg_DmgEvLife <= .405 then
                if udg_DamageEventExplodesUnit then
                    SetUnitExploded(udg_DamageEventTarget, true)
                endif
                DisableTrigger(udg_DamageEventTrigger)
                UnitDamageTarget(udg_DamageEventSource, udg_DamageEventTarget, 999, false, false, null, null, null)
                EnableTrigger(udg_DamageEventTrigger)
            endif
        else
            if GetUnitStateSwap(UNIT_STATE_MAX_LIFE, udg_DamageEventTarget) < udg_DmgEvLife then
                UnitAddAbilityBJ(udg_DamageBlockingAbility, udg_DamageEventTarget)
                udg_DmgEvStack[udg_DmgEvN] = udg_DamageEventTarget
                udg_DmgEvN = udg_DmgEvN + 1
                if udg_DmgEvN == 1 then
                    TimerStart(udg_DmgEvTimer, 0, false, function DmgEvRemoveAbilities)
                endif
            endif
            SetUnitLifeBJ(udg_DamageEventTarget, udg_DmgEvLife)
        endif
    endif
endfunction

function FireRecursiveDmgEv
    real d = udg_DamageEventAmount
    unit s = udg_DamageEventSource
    unit t = udg_DamageEventTarget
    integer ptype = udg_DmgTypPrev
    boolean explode = udg_DamageEventExplodesUnit
    boolean override = udg_DamageEventOverride
    real prev = udg_DamageEventPrevAmt
    DmgEvSetVars()
    if udg_DamageEventTarget != t or udg_DamageEventSource != s or udg_DamageEventAmount != d or udg_DamageEventType != ptype then
        udg_DamageEvent = 0.00
        udg_DamageModifierEvent = 0.00
        FireDmgEv()
    else
        ClearTextMessagesBJ(bj_FORCE_ALL_PLAYERS)
        DisplayTimedTextToForce(bj_FORCE_ALL_PLAYERS, 999.00, "TRIGSTR_064")
    endif
    udg_DamageEventOverride = override
    udg_DamageEventExplodesUnit = explode
    udg_DamageEventPrevAmt = prev
    udg_DmgTypPrev = ptype
    udg_DamageEventAmount = d
    udg_DamageEventSource = s
    udg_DamageEventTarget = t
endfunction

function OnDmgEv returns boolean
    if udg_DamageEvent == 0.00 then
        udg_DmgTypPrev = udg_DamageEventType
        DmgEvSetVars()
        FireDmgEv()
        udg_DamageModifierEvent = 0.00
        udg_DamageEvent = 0.00
        udg_DamageEventType = 0
    else
        FireRecursiveDmgEv()
    endif
    return false
endfunction

function CreateDmgEv
    udg_DamageEventTrigger = CreateTrigger()
    TriggerAddCondition(udg_DamageEventTrigger, Filter(function OnDmgEv))
endfunction

function SetupDmgEv returns boolean
    integer pdex = udg_UDex
    if udg_UnitIndexEvent == 1.00 then
        udg_TempUnit = udg_UDexUnits[udg_UDex]
        if GetUnitAbilityLevel(udg_TempUnit, 0x416C6F63) == 0 and not IsUnitType(udg_TempUnit, UNIT_TYPE_STRUCTURE) then
            udg_UnitDamageRegistered[udg_UDex] = true
            TriggerRegisterUnitEvent(udg_DamageEventTrigger, udg_TempUnit, EVENT_UNIT_DAMAGED)
        endif
    else
        if udg_UnitDamageRegistered[udg_UDex] then
            udg_UnitDamageRegistered[udg_UDex] = false
            udg_DamageEventsWasted = udg_DamageEventsWasted + 1
            if udg_DamageEventsWasted == 15 then
                udg_DamageEventsWasted = 0
                DestroyTrigger(udg_DamageEventTrigger)
                CreateDmgEv()
                udg_UDex = udg_UDexNext[0]
                loop
                    exitwhen udg_UDex == 0
                    if udg_UnitDamageRegistered[udg_UDex] then
                        TriggerRegisterUnitEvent(udg_DamageEventTrigger, udg_UDexUnits[udg_UDex], EVENT_UNIT_DAMAGED)
                    endif
                    udg_UDex = udg_UDexNext[udg_UDex]
                endloop
                udg_UDex = pdex
            endif
        endif
    endif
    return false
endfunction

function InitDamageEvent
    CreateDmgEv()
    TriggerAddCondition(GetTriggeringTrigger(), Filter(function SetupDmgEv))
    udg_UnitIndexerEnabled = false
    udg_TempUnit = CreateUnit(Player(15), 0x756C6F63, 0, 0, 0)
    udg_UnitIndexerEnabled = true
    UnitAddAbilityBJ(udg_DamageBlockingAbility, udg_TempUnit)
    RemoveUnit(udg_TempUnit)
    StartTimerBJ(udg_DmgEvTimer, false, 0.00)
    ConditionalTriggerExecute(GetTriggeringTrigger())
endfunction

function InitTrig_Damage_Engine
    gg_trg_Damage_Engine = CreateTrigger()
    TriggerRegisterVariableEvent(gg_trg_Damage_Engine, "udg_UnitIndexEvent", EQUAL, 1.00)
    TriggerRegisterVariableEvent(gg_trg_Damage_Engine, "udg_UnitIndexEvent", EQUAL, 2.00)
    TriggerAddAction(gg_trg_Damage_Engine, function Trig_Damage_Engine_Actions)
endfunction
