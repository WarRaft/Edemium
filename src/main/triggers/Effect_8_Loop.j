integer udg_BE_TempIndex = 0
real array udg_BE_Distance
real udg_BE_TotalDistance = 0
group udg_BE_Group = null
unit udg_BE_PickedUnits = null
trigger gg_trg_Effect_8_Loop = null

function Trig_Effect_8_Loop_Func001Func001Func030Func004A
    udg_BE_PickedUnits = GetEnumUnit()
    if not (not IsUnitType(udg_BE_PickedUnits, UNIT_TYPE_STRUCTURE) and IsUnitAliveBJ(udg_BE_PickedUnits) and udg_BE_PickedUnits != udg_BE_Target[udg_BE_TempIndex] and GetOwningPlayer(udg_BE_PickedUnits) == Player(0) or GetOwningPlayer(udg_BE_PickedUnits) == Player(11)) then
        GroupRemoveUnitSimple(udg_BE_PickedUnits, udg_BE_Group)
    endif
endfunction

function Trig_Effect_8_Loop_Actions
    udg_BE_TempIndex = 1
    loop
        exitwhen udg_BE_TempIndex > udg_BE_MaxIndex
        if udg_BE_CurrentBounces[udg_BE_TempIndex] <= udg_BE_Bounces[udg_BE_AbilityIndex[udg_BE_TempIndex]] then
            udg_BE_TempPoint3 = GetUnitLoc(udg_BE_Target[udg_BE_TempIndex])
            udg_BE_TempPoint2 = GetUnitLoc(udg_BE_Dummy[udg_BE_TempIndex])
            udg_BE_Distance[udg_BE_TempIndex] = DistanceBetweenPoints(udg_BE_TempPoint3, udg_BE_TempPoint2)
            udg_BE_DistanceTravelled[udg_BE_TempIndex] = udg_BE_DistanceTravelled[udg_BE_TempIndex] + udg_BE_Speed[udg_BE_AbilityIndex[udg_BE_TempIndex]]
            udg_BE_TotalDistance = udg_BE_DistanceTravelled[udg_BE_TempIndex] + udg_BE_Distance[udg_BE_TempIndex]
            udg_BE_Angle[udg_BE_TempIndex] = AngleBetweenPoints(udg_BE_TempPoint2, udg_BE_TempPoint3)
            udg_BE_TempPoint = PolarProjectionBJ(udg_BE_TempPoint2, udg_BE_Speed[udg_BE_AbilityIndex[udg_BE_TempIndex]], udg_BE_Angle[udg_BE_TempIndex])
            SetUnitFlyHeightBJ(udg_BE_Dummy[udg_BE_TempIndex], 4.00 * udg_BE_Height[udg_BE_AbilityIndex[udg_BE_TempIndex]] * (udg_BE_DistanceTravelled[udg_BE_TempIndex] * ((udg_BE_TotalDistance - udg_BE_DistanceTravelled[udg_BE_TempIndex]) / (udg_BE_TotalDistance * udg_BE_TotalDistance))), 0.00)
            SetUnitPositionLocFacingBJ(udg_BE_Dummy[udg_BE_TempIndex], udg_BE_TempPoint, udg_BE_Angle[udg_BE_TempIndex])
            if udg_BE_Distance[udg_BE_TempIndex] <= 50.00 then
                if IsUnitAlly(udg_BE_Target[udg_BE_TempIndex], udg_BE_Player[udg_BE_TempIndex]) then
                    SetUnitLifeBJ(udg_BE_Target[udg_BE_TempIndex], GetUnitStateSwap(UNIT_STATE_LIFE, udg_BE_Target[udg_BE_TempIndex]) + udg_BE_Heal[udg_BE_TempIndex])
                    AddSpecialEffectLocBJ(udg_BE_TempPoint3, udg_BE_PosSpecialEffect)
                    DestroyEffectBJ(GetLastCreatedEffectBJ())
                    CreateTextTagUnitBJ("+" + I2S(R2I(udg_BE_Heal[udg_BE_TempIndex])), udg_BE_Target[udg_BE_TempIndex], 0, 8.00, 0.00, 100.00, 0.00, 0)
                    SetTextTagVelocityBJ(GetLastCreatedTextTag(), 90.00, GetRandomReal(80.00, 100.00))
                    SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
                    SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.00)
                    SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.60)
                else
                    UnitDamageTargetBJ(udg_BE_Caster[udg_BE_TempIndex], udg_BE_Target[udg_BE_TempIndex], udg_BE_Damage[udg_BE_TempIndex], udg_BE_AttackType, udg_BE_DamageType)
                    AddSpecialEffectLocBJ(udg_BE_TempPoint3, udg_BE_PosSpecialEffect)
                    DestroyEffectBJ(GetLastCreatedEffectBJ())
                    CreateTextTagUnitBJ(I2S(R2I(udg_BE_Damage[udg_BE_TempIndex])), udg_BE_Target[udg_BE_TempIndex], 0, 8.00, 100.00, 0.00, 0.00, 0)
                    SetTextTagVelocityBJ(GetLastCreatedTextTag(), 90.00, GetRandomReal(80.00, 100.00))
                    SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
                    SetTextTagLifespanBJ(GetLastCreatedTextTag(), 0.70)
                    SetTextTagFadepointBJ(GetLastCreatedTextTag(), 0.40)
                endif
                udg_BE_Group = GetUnitsInRangeOfLocAll(udg_BE_SearchAoE[udg_BE_AbilityIndex[udg_BE_TempIndex]], udg_BE_TempPoint2)
                ForGroupBJ(udg_BE_Group, function Trig_Effect_8_Loop_Func001Func001Func030Func004A)
                if CountUnitsInGroup(udg_BE_Group) == 0 then
                    udg_BE_CurrentBounces[udg_BE_TempIndex] = udg_BE_Bounces[udg_BE_AbilityIndex[udg_BE_TempIndex]]
                endif
                udg_BE_Target[udg_BE_TempIndex] = GroupPickRandomUnit(udg_BE_Group)
                SetUnitScalePercent(udg_BE_Dummy[udg_BE_TempIndex], 100.00 + udg_BE_SizeIncrement[udg_BE_TempIndex], 100.00 + udg_BE_SizeIncrement[udg_BE_TempIndex], 100.00 + udg_BE_SizeIncrement[udg_BE_TempIndex])
                udg_BE_Damage[udg_BE_TempIndex] = udg_BE_Damage[udg_BE_TempIndex] + udg_BE_DamageAddition[udg_BE_AbilityIndex[udg_BE_TempIndex]]
                udg_BE_Heal[udg_BE_TempIndex] = udg_BE_Heal[udg_BE_TempIndex] + udg_BE_HealAddition[udg_BE_AbilityIndex[udg_BE_TempIndex]]
                udg_BE_CurrentBounces[udg_BE_TempIndex] = udg_BE_CurrentBounces[udg_BE_TempIndex] + 1
                udg_BE_SizeIncrement[udg_BE_TempIndex] = udg_BE_SizeIncrement[udg_BE_TempIndex] + udg_BE_CSizeIncrement
                udg_BE_DistanceTravelled[udg_BE_TempIndex] = 0.00
                DestroyGroup(udg_BE_Group)
            endif
            RemoveLocation(udg_BE_TempPoint)
            RemoveLocation(udg_BE_TempPoint2)
            RemoveLocation(udg_BE_TempPoint3)
        else
            DestroyEffectBJ(udg_BE_FX[udg_BE_TempIndex])
            udg_BE_FX[udg_BE_TempIndex] = udg_BE_FX[udg_BE_MaxIndex]
            KillUnit(udg_BE_Dummy[udg_BE_TempIndex])
            udg_BE_Dummy[udg_BE_TempIndex] = udg_BE_Dummy[udg_BE_MaxIndex]
            udg_BE_Target[udg_BE_TempIndex] = udg_BE_Target[udg_BE_MaxIndex]
            udg_BE_Caster[udg_BE_TempIndex] = udg_BE_Caster[udg_BE_MaxIndex]
            udg_BE_Player[udg_BE_TempIndex] = udg_BE_Player[udg_BE_MaxIndex]
            udg_BE_CurrentBounces[udg_BE_TempIndex] = udg_BE_CurrentBounces[udg_BE_MaxIndex]
            udg_BE_Angle[udg_BE_TempIndex] = udg_BE_Angle[udg_BE_MaxIndex]
            udg_BE_Distance[udg_BE_TempIndex] = udg_BE_Distance[udg_BE_MaxIndex]
            udg_BE_DistanceTravelled[udg_BE_TempIndex] = udg_BE_DistanceTravelled[udg_BE_MaxIndex]
            udg_BE_SizeIncrement[udg_BE_TempIndex] = udg_BE_SizeIncrement[udg_BE_MaxIndex]
            udg_BE_TempIndex = udg_BE_TempIndex - 1
            udg_BE_MaxIndex = udg_BE_MaxIndex - 1
            if udg_BE_MaxIndex == 0 then
                DisableTrigger(gg_trg_Effect_8_Loop)
            endif
        endif
        udg_BE_TempIndex = udg_BE_TempIndex + 1
    endloop
endfunction

function InitTrig_Effect_8_Loop
    gg_trg_Effect_8_Loop = CreateTrigger()
    DisableTrigger(gg_trg_Effect_8_Loop)
    TriggerRegisterTimerEventPeriodic(gg_trg_Effect_8_Loop, 0.03)
    TriggerAddAction(gg_trg_Effect_8_Loop, function Trig_Effect_8_Loop_Actions)
endfunction
