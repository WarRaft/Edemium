trigger gg_trg_Armor_Use = null

function Trig_Armor_Use_Conditions returns boolean
    return GetSpellAbilityId() == 0x4130334D
endfunction

function Trig_Armor_Use_Func002Func003Func001Func001Func002Func008002003 returns boolean
    return GetBooleanAnd(not IsUnitType(GetFilterUnit(), UNIT_TYPE_STRUCTURE), GetBooleanAnd(not IsUnitType(GetFilterUnit(), UNIT_TYPE_FLYING), GetBooleanAnd(not IsUnitDeadBJ(GetFilterUnit()), not IsUnitAlly(GetFilterUnit(), GetOwningPlayer(udg_Arct)) and not IsUnitType(GetFilterUnit(), UNIT_TYPE_MECHANICAL) and not IsUnitType(GetFilterUnit(), UNIT_TYPE_MAGIC_IMMUNE))))
endfunction

function Trig_Armor_Use_Func002Func003Func001Func001Func002Func009A
    UnitDamageTarget(udg_Arct, GetEnumUnit(), udg_SB_Damage[1], true, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_FORCE, WEAPON_TYPE_WHOKNOWS)
    if udg_KB_Skip == 0 then
        EnableTrigger(gg_trg_Knockback_System)
    endif
    udg_KB_Skip = udg_KB_Skip + 1
    udg_KB_Times = udg_KB_Times + 1
    udg_KB_Off[udg_KB_Times] = true
    udg_KB_Target[udg_KB_Times] = GetEnumUnit()
    PauseUnit(udg_KB_Target[udg_KB_Times], true)
    DestroyEffect(udg_CreepCastEffect[GetUnitUserData(udg_KB_Target[udg_KB_Times])])
    udg_KB_Point[1] = GetUnitLoc(udg_KB_Target[udg_KB_Times])
    udg_KB_Angle[udg_KB_Times] = AngleBetweenPoints(udg_KB_Point[0], udg_KB_Point[1])
    udg_KB_Distance[udg_KB_Times] = 200.00
    udg_KB_Speed[udg_KB_Times] = udg_KB_Distance[udg_KB_Times] / 25.00
    udg_KB_Spam[udg_KB_Times] = 10
    RemoveLocation(udg_KB_Point[1])
endfunction

function Trig_Armor_Use_Actions
    if udg_IG_ItemEnchant[1] == 2 then
        udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_LIFE, udg_Arct) * 20.00 / 100.00
        if GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) > udg_AbilityPower then
            SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) - udg_AbilityPower)
            udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_MANA, udg_Arct) * 10.00 / 100.00
            SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) + udg_AbilityPower)
            AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "war3mapImported\\Mana Burn Red.mdx")
            DestroyEffect(bj_lastCreatedEffect)
        endif
    else
        if udg_IG_ItemEnchant[1] == 3 then
            udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_MANA, udg_Arct) * 20.00 / 100.00
            if GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) > udg_AbilityPower then
                SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - udg_AbilityPower)
                udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_LIFE, udg_Arct) * 20.00 / 100.00
                SetUnitLifeBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_LIFE, udg_Arct) + udg_AbilityPower)
                AddSpecialEffectTargetUnitBJ("origin", udg_Arct, "war3mapImported\\Mana Burn.mdx")
                DestroyEffect(bj_lastCreatedEffect)
            endif
        else
            if udg_IG_ItemEnchant[1] == 4 then
                udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_MANA, udg_Arct) * 50.00 / 100.00
                if GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) > udg_AbilityPower then
                    SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - udg_AbilityPower)
                    udg_Point = GetUnitLoc(udg_Arct)
                    udg_RandomNumber = GetRandomInt(1, 3)
                    if udg_RandomNumber == 1 then
                        CreateItemLoc(0x49303131, udg_Point)
                    else
                        if udg_RandomNumber == 2 then
                            CreateItemLoc(0x49303055, udg_Point)
                        else
                            CreateItemLoc(0x49303143, udg_Point)
                        endif
                    endif
                    PlaySoundAtPointBJ(gg_snd_FrogWhat1, 100.00, udg_Point, 150.00)
                    RemoveLocation(udg_Point)
                    AddSpecialEffectTargetUnitBJ("chest", udg_Arct, "war3mapImported\\Holy_Heal_Small.mdx")
                    DestroyEffect(bj_lastCreatedEffect)
                endif
            else
                if udg_IG_ItemEnchant[1] == 5 then
                    udg_AbilityPower = GetUnitStateSwap(UNIT_STATE_MAX_MANA, udg_Arct) * 20.00 / 100.00
                    if GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) > udg_AbilityPower then
                        SetUnitManaBJ(udg_Arct, GetUnitStateSwap(UNIT_STATE_MANA, udg_Arct) - udg_AbilityPower)
                        udg_SB_Damage[1] = 30.00 + (I2R(GetHeroStatBJ(bj_HEROSTAT_STR, udg_Arct, true)) + I2R(GetHeroStatBJ(bj_HEROSTAT_AGI, udg_Arct, true)))
                        udg_KB_Point[3] = GetUnitLoc(udg_Arct)
                        AddSpecialEffectTargetUnitBJ("chest", udg_Arct, "war3mapImported\\ArcaneExplosion.mdx")
                        DestroyEffect(bj_lastCreatedEffect)
                        udg_KB_Point[0] = udg_KB_Point[3]
                        udg_SB_Group[1] = GetUnitsInRangeOfLocMatching(300.00, udg_KB_Point[3], Condition(function Trig_Armor_Use_Func002Func003Func001Func001Func002Func008002003))
                        ForGroupBJ(udg_SB_Group[1], function Trig_Armor_Use_Func002Func003Func001Func001Func002Func009A)
                        DestroyGroup(udg_SB_Group[1])
                        RemoveLocation(udg_KB_Point[0])
                        RemoveLocation(udg_KB_Point[3])
                    endif
                endif
            endif
        endif
    endif
endfunction

function InitTrig_Armor_Use
    gg_trg_Armor_Use = CreateTrigger()
    DisableTrigger(gg_trg_Armor_Use)
    TriggerRegisterUnitEvent(gg_trg_Armor_Use, gg_unit_H000_0004, EVENT_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Armor_Use, Condition(function Trig_Armor_Use_Conditions))
    TriggerAddAction(gg_trg_Armor_Use, function Trig_Armor_Use_Actions)
endfunction
