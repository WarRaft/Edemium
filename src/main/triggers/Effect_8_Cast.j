trigger gg_trg_Effect_8_Cast = null

function Trig_Effect_8_Cast_Func018A
    if GetOwningPlayer(GetEnumUnit()) == Player(11) then
        udg_BE_Target[udg_BE_MaxIndex] = GetEnumUnit()
    endif
endfunction

function Trig_Effect_8_Cast_Actions
    if udg_BE_MaxIndex == 0 then
        EnableTrigger(gg_trg_Effect_8_Loop)
    endif
    udg_BE_MaxIndex = udg_BE_MaxIndex + 1
    udg_BE_Caster[udg_BE_MaxIndex] = udg_Arct
    udg_Point = GetUnitLoc(udg_Arct)
    udg_UnitGroup = GetUnitsInRangeOfLocMatching(400.00, udg_Point, null)
    RemoveLocation(udg_Point)
    udg_D_Pick = GetUnitsOfPlayerMatching(Player(0), null)
    GroupRemoveGroup(udg_D_Pick, udg_UnitGroup)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsOfPlayerMatching(Player(1), null)
    GroupRemoveGroup(udg_D_Pick, udg_UnitGroup)
    DestroyGroup(udg_D_Pick)
    udg_D_Pick = GetUnitsOfPlayerMatching(Player(PLAYER_NEUTRAL_PASSIVE), null)
    GroupRemoveGroup(udg_D_Pick, udg_UnitGroup)
    DestroyGroup(udg_D_Pick)
    ForGroupBJ(GetRandomSubGroup(1, udg_UnitGroup), function Trig_Effect_8_Cast_Func018A)
    DestroyGroup(udg_UnitGroup)
    udg_BE_AbilityIndex[udg_BE_MaxIndex] = udg_AS_AbilityLVL[8]
    udg_BE_DistanceTravelled[udg_BE_MaxIndex] = 0.00
    udg_AbilityPower = I2R(udg_CO_Power) + I2R(udg_CO_Combo)
    udg_AbilityPower = udg_AbilityPower + I2R(GetHeroStatBJ(bj_HEROSTAT_INT, udg_Arct, true))
    udg_BE_Damage[udg_BE_MaxIndex] = udg_AbilityPower
    udg_BE_Heal[udg_BE_MaxIndex] = udg_AbilityPower
    udg_BE_SizeIncrement[udg_BE_MaxIndex] = udg_BE_CSizeIncrement
    udg_BE_CurrentBounces[udg_BE_MaxIndex] = 0
    udg_BE_Player[udg_BE_MaxIndex] = GetTriggerPlayer()
    udg_BE_TempPoint2 = GetUnitLoc(udg_BE_Caster[udg_BE_MaxIndex])
    udg_BE_TempPoint3 = GetUnitLoc(udg_BE_Target[udg_BE_MaxIndex])
    udg_BE_Angle[udg_BE_MaxIndex] = AngleBetweenPoints(udg_BE_TempPoint2, udg_BE_TempPoint3)
    CreateNUnitsAtLoc(1, udg_BE_DummyType, udg_BE_Player[udg_BE_MaxIndex], udg_BE_TempPoint2, udg_BE_Angle[udg_BE_MaxIndex])
    udg_BE_Dummy[udg_BE_MaxIndex] = bj_lastCreatedUnit
    AddSpecialEffectTargetUnitBJ("origin", udg_BE_Dummy[udg_BE_MaxIndex], udg_BE_Model)
    udg_BE_FX[udg_BE_MaxIndex] = bj_lastCreatedEffect
    RemoveLocation(udg_BE_TempPoint2)
    RemoveLocation(udg_BE_TempPoint3)
endfunction

function InitTrig_Effect_8_Cast
    gg_trg_Effect_8_Cast = CreateTrigger()
    TriggerAddAction(gg_trg_Effect_8_Cast, function Trig_Effect_8_Cast_Actions)
endfunction
