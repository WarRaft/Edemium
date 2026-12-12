trigger gg_trg_Effect_12_Periodic = null

function Trig_Effect_12_Periodic_Func002Func007A
    udg_Point2 = GetUnitLoc(GetEnumUnit())
    if GetOwningPlayer(GetEnumUnit()) == Player(11) and GetTerrainTypeBJ(udg_Point2) == 0x446C7663 then
        udg_AbilityPower = I2R(udg_CO_Power) + (I2R(udg_CO_Combo) + I2R(GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true)))
        UnitDamageTargetBJ(udg_Arct, GetEnumUnit(), udg_AbilityPower, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL)
        CreateTextTagUnitBJ(I2S(R2I(udg_AbilityPower)), GetEnumUnit(), 0, 8.00, 100.00, 0.00, 0.00, 0)
        SetTextTagVelocityBJ(GetLastCreatedTextTag(), 90.00, GetRandomReal(80.00, 100.00))
        SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
        SetTextTagLifespanBJ(GetLastCreatedTextTag(), 0.70)
        SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.40)
        AddSpecialEffectTargetUnitBJ("chest", GetEnumUnit(), "Abilities\\Weapons\\FireBallMissile\\FireBallMissile.mdl")
        DestroyEffectBJ(GetLastCreatedEffectBJ())
    endif
    RemoveLocation(udg_Point2)
endfunction

function Trig_Effect_12_Periodic_Actions
    udg_Point = GetUnitLoc(udg_Arct)
    if GetTerrainTypeBJ(udg_Point) == 0x446C7663 then
        CreateNUnitsAtLoc(1, 0x68303039, Player(0), udg_Point, bj_UNIT_FACING)
        UnitAddAbilityBJ(0x4130334C, GetLastCreatedUnit())
        UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
        SetUnitAbilityLevelSwapped(0x4130334C, GetLastCreatedUnit(), udg_AS_AbilityLVL[12])
        IssueTargetOrderBJ(GetLastCreatedUnit(), "innerfire", udg_Arct)
        udg_UnitGroup = GetUnitsInRangeOfLocAll(250.00, udg_Point)
        ForGroupBJ(udg_UnitGroup, function Trig_Effect_12_Periodic_Func002Func007A)
        DestroyGroup(udg_UnitGroup)
    endif
    RemoveLocation(udg_Point)
endfunction

function InitTrig_Effect_12_Periodic
    gg_trg_Effect_12_Periodic = CreateTrigger()
    TriggerRegisterTimerEventPeriodic(gg_trg_Effect_12_Periodic, 1.00)
    TriggerAddAction(gg_trg_Effect_12_Periodic, function Trig_Effect_12_Periodic_Actions)
endfunction
