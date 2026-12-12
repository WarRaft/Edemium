trigger gg_trg_Effect_12_Periodic = null

function Trig_Effect_12_Periodic_Func002Func007A
    udg_Point2 = GetUnitLoc(GetEnumUnit())
    if GetOwningPlayer(GetEnumUnit()) == Player(11) and GetTerrainTypeBJ(udg_Point2) == 0x446C7663 then
        udg_AbilityPower = I2R(udg_CO_Power) + (I2R(udg_CO_Combo) + I2R(GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true)))
        UnitDamageTarget(udg_Arct, GetEnumUnit(), udg_AbilityPower, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
        CreateTextTagUnitBJ(I2S(R2I(udg_AbilityPower)), GetEnumUnit(), 0, 8.00, 100.00, 0.00, 0.00, 0)
        SetTextTagVelocityBJ(bj_lastCreatedTextTag, 90.00, GetRandomReal(80.00, 100.00))
        SetTextTagPermanent(bj_lastCreatedTextTag, false)
        SetTextTagLifespan(bj_lastCreatedTextTag, 0.70)
        SetTextTagFadepoint(bj_lastCreatedTextTag, 0.40)
        AddSpecialEffectTargetUnitBJ("chest", GetEnumUnit(), "Abilities\\Weapons\\FireBallMissile\\FireBallMissile.mdl")
        DestroyEffect(bj_lastCreatedEffect)
    endif
    RemoveLocation(udg_Point2)
endfunction

function Trig_Effect_12_Periodic_Actions
    udg_Point = GetUnitLoc(udg_Arct)
    if GetTerrainTypeBJ(udg_Point) == 0x446C7663 then
        CreateNUnitsAtLoc(1, 0x68303039, Player(0), udg_Point, bj_UNIT_FACING)
        UnitAddAbility(bj_lastCreatedUnit, 0x4130334C)
        UnitApplyTimedLife(bj_lastCreatedUnit, 0x42544C46, 1.00)
        SetUnitAbilityLevel(bj_lastCreatedUnit, 0x4130334C, udg_AS_AbilityLVL[12])
        IssueTargetOrder( bj_lastCreatedUnit, "innerfire", udg_Arct )
        udg_UnitGroup = GetUnitsInRangeOfLocMatching(250.00, udg_Point, null)
        ForGroupBJ(udg_UnitGroup, function Trig_Effect_12_Periodic_Func002Func007A)
        DestroyGroup(udg_UnitGroup)
    endif
    RemoveLocation(udg_Point)
endfunction

function InitTrig_Effect_12_Periodic
    gg_trg_Effect_12_Periodic = CreateTrigger()
    TriggerRegisterTimerEvent(gg_trg_Effect_12_Periodic, 1.00, true)
    TriggerAddAction(gg_trg_Effect_12_Periodic, function Trig_Effect_12_Periodic_Actions)
endfunction
