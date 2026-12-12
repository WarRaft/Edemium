trigger gg_trg_Trap_Periodic_Explosion = null

function Trig_Trap_Periodic_Explosion_Conditions returns boolean
    return GetUnitTypeId(GetTriggerUnit()) == 0x68303057
endfunction

function Trig_Trap_Periodic_Explosion_Func002Func001Func005A
    if GetOwningPlayer(GetEnumUnit()) == Player(0) then
        udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_LIFE, udg_Arct)
        udg_AbilityPower = udg_AbilityPower / 3.00
        UnitDamageTarget(GetTriggerUnit(), GetEnumUnit(), udg_AbilityPower, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
    endif
endfunction

function Trig_Trap_Periodic_Explosion_Func002Func006A
    if GetOwningPlayer(GetEnumUnit()) == Player(0) then
        udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_MANA, udg_Arct)
        udg_AbilityPower = udg_AbilityPower / 3.00
        SetUnitManaBJ(GetEnumUnit(), GetUnitState(GetEnumUnit(), UNIT_STATE_MANA) - udg_AbilityPower)
    endif
endfunction

function Trig_Trap_Periodic_Explosion_Actions
    if GetSpellAbilityId() == 0x41303052 then
        udg_Point = GetUnitLoc(GetTriggerUnit())
        udg_UnitGroup = GetUnitsInRangeOfLocMatching(380.00, udg_Point, null)
        AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Ground Slam Blue.mdx")
        DestroyEffect(bj_lastCreatedEffect)
        ForGroupBJ(udg_UnitGroup, function Trig_Trap_Periodic_Explosion_Func002Func006A)
        DestroyGroup(udg_UnitGroup)
        RemoveLocation(udg_Point)
    else
        if GetSpellAbilityId() == 0x41303051 then
            udg_Point = GetUnitLoc(GetTriggerUnit())
            udg_UnitGroup = GetUnitsInRangeOfLocMatching(380.00, udg_Point, null)
            AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Ground Slam Fire.mdx")
            DestroyEffect(bj_lastCreatedEffect)
            ForGroupBJ(udg_UnitGroup, function Trig_Trap_Periodic_Explosion_Func002Func001Func005A)
            DestroyGroup(udg_UnitGroup)
            RemoveLocation(udg_Point)
        endif
    endif
endfunction

function InitTrig_Trap_Periodic_Explosion
    gg_trg_Trap_Periodic_Explosion = CreateTrigger()
    TriggerRegisterPlayerUnitEvent(gg_trg_Trap_Periodic_Explosion, Player(1), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
    TriggerAddCondition(gg_trg_Trap_Periodic_Explosion, Condition(function Trig_Trap_Periodic_Explosion_Conditions))
    TriggerAddAction(gg_trg_Trap_Periodic_Explosion, function Trig_Trap_Periodic_Explosion_Actions)
endfunction
