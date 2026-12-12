trigger gg_trg_Secret_Found = null

function Trig_Secret_Found_Conditions returns boolean
    return GetSpellAbilityId() == 0x4130335A
endfunction

function Trig_Secret_Found_Func003A
    if GetUnitTypeId(GetEnumUnit()) == 0x68303044 then
        udg_Point = GetUnitLoc(GetEnumUnit())
        if DistanceBetweenPoints(udg_Point, udg_D_Point1) <= 200.00 then
            AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Holy_Heal.mdx")
            DestroyEffect(bj_lastCreatedEffect)
            RemoveUnit(GetEnumUnit())
            UnitRemoveAbility(udg_Arct, 0x42303039)
            udg_RandomNumber = GetRandomInt(1, 2)
            if udg_RandomNumber == 1 then
                udg_RandomNumber = GetRandomInt(6, 10)
                udg_LightOrbs[2] = udg_LightOrbs[2] + udg_RandomNumber
                udg_LightIterations = udg_LightIterations + GetRandomInt(6, 10)
                EnableTrigger(gg_trg_Orbs_Spawn)
            else
                if udg_RandomNumber == 2 then
                    udg_RandomNumber = GetRandomInt(1, 2)
                    bj_forLoopAIndex = 1
                    bj_forLoopAIndexEnd = udg_RandomNumber
                    loop
                        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
                        CreateItemLoc(0x4930304D, udg_Point)
                        bj_forLoopAIndex = bj_forLoopAIndex + 1
                    endloop
                endif
            endif
        else
            CreateTextTagUnitBJ("TRIGSTR_6499", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
            SetTextTagVelocityBJ(bj_lastCreatedTextTag, 45.00, 90.00)
            SetTextTagPermanent(bj_lastCreatedTextTag, false)
            SetTextTagLifespan(bj_lastCreatedTextTag, 2.00)
            SetTextTagFadepoint(bj_lastCreatedTextTag, 1.50)
        endif
        UnitRemoveAbility(udg_Arct, 0x4130335A)
        RemoveLocation(udg_Point)
    endif
endfunction

function Trig_Secret_Found_Actions
    udg_D_Point1 = GetUnitLoc(udg_Arct)
    udg_D_Pick = GetUnitsInRangeOfLocMatching(450.00, udg_D_Point1, null)
    ForGroupBJ(udg_D_Pick, function Trig_Secret_Found_Func003A)
    RemoveLocation(udg_D_Point1)
    DestroyGroup(udg_D_Pick)
endfunction

function InitTrig_Secret_Found
    gg_trg_Secret_Found = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Secret_Found, gg_unit_H000_0004, EVENT_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Secret_Found, Condition(function Trig_Secret_Found_Conditions))
    TriggerAddAction(gg_trg_Secret_Found, function Trig_Secret_Found_Actions)
endfunction
