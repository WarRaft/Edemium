trigger gg_trg_Flying_Missile_Setings = null

function Trig_Flying_Missile_Setings_Conditions returns boolean
    return 0x4130354B == GetSpellAbilityId()
endfunction

function Trig_Flying_Missile_Setings_Actions
    if udg_BL_Skip == 0 then
        EnableTrigger(gg_trg_Flying_Missile_Loop)
    endif
    udg_BL_Skip = udg_BL_Skip + 1
    udg_BL_Times = udg_BL_Times + 1
    udg_BL_Off[udg_BL_Times] = true
    udg_BL_Hero[udg_BL_Times] = GetSpellAbilityUnit()
    udg_BL_Point[0] = GetUnitLoc(GetSpellAbilityUnit())
    udg_BL_Point[1] = GetSpellTargetLoc()
    udg_BL_Angle[udg_BL_Times] = AngleBetweenPoints(udg_BL_Point[0], udg_BL_Point[1])
    udg_BL_Distance[udg_BL_Times] = 1000.00
    udg_BL_Speed[udg_BL_Times] = 11.25
    udg_BL_AoE[udg_BL_Times] = 100.00
    udg_BL_Collision[udg_BL_Times] = 50.00
    CreateNUnitsAtLoc(1, 0x6E303053, GetOwningPlayer(udg_BL_Hero[udg_BL_Times]), udg_BL_Point[0], udg_BL_Angle[udg_BL_Times])
    udg_BL_Missile[udg_BL_Times] = GetLastCreatedUnit()
    SetUnitFlyHeightBJ(udg_BL_Missile[udg_BL_Times], 30.00, 0.00)
    if GetUnitTypeId(GetTriggerUnit()) == 0x68303133 then
        udg_BL_Dmg[udg_BL_Times] = 50.00 * I2R(udg_Difficulty)
        AddSpecialEffectTargetUnitBJ("chest", udg_BL_Missile[udg_BL_Times], "Abilities\\Weapons\\LordofFlameMissile\\LordofFlameMissile.mdl")
        udg_BL_Effect1[udg_BL_Times] = GetLastCreatedEffectBJ()
        AddSpecialEffectTargetUnitBJ("chest", udg_BL_Missile[udg_BL_Times], "Abilities\\Weapons\\VengeanceMissile\\VengeanceMissile.mdl")
        udg_BL_Effect2[udg_BL_Times] = GetLastCreatedEffectBJ()
    else
        if GetUnitTypeId(GetTriggerUnit()) == 0x68303134 and GetUnitUserData(GetTriggerUnit()) != 22 then
            udg_BL_Dmg[udg_BL_Times] = 50.00 * I2R(udg_Difficulty)
            AddSpecialEffectTargetUnitBJ("chest", udg_BL_Missile[udg_BL_Times], "Abilities\\Weapons\\AvengerMissile\\AvengerMissile.mdl")
            udg_BL_Effect1[udg_BL_Times] = GetLastCreatedEffectBJ()
            AddSpecialEffectTargetUnitBJ("chest", udg_BL_Missile[udg_BL_Times], "Abilities\\Weapons\\AvengerMissile\\AvengerMissile.mdl")
            udg_BL_Effect2[udg_BL_Times] = GetLastCreatedEffectBJ()
        else
            if GetUnitTypeId(GetTriggerUnit()) == 0x68303134 and GetUnitUserData(GetTriggerUnit()) == 22 then
                udg_BL_Dmg[udg_BL_Times] = 120.00 * I2R(udg_Difficulty)
                AddSpecialEffectTargetUnitBJ("chest", udg_BL_Missile[udg_BL_Times], "Abilities\\Weapons\\GreenDragonMissile\\GreenDragonMissile.mdl")
                udg_BL_Effect1[udg_BL_Times] = GetLastCreatedEffectBJ()
                AddSpecialEffectTargetUnitBJ("chest", udg_BL_Missile[udg_BL_Times], "Abilities\\Weapons\\ChimaeraAcidMissile\\ChimaeraAcidMissile.mdl")
                udg_BL_Effect2[udg_BL_Times] = GetLastCreatedEffectBJ()
            else
                if GetUnitTypeId(GetTriggerUnit()) == 0x68303039 and GetUnitUserData(GetTriggerUnit()) == 33 then
                    udg_BL_Dmg[udg_BL_Times] = 200.00 * I2R(udg_Difficulty)
                    AddSpecialEffectTargetUnitBJ("chest", udg_BL_Missile[udg_BL_Times], "war3mapImported\\Black Missile.mdx")
                    udg_BL_Effect1[udg_BL_Times] = GetLastCreatedEffectBJ()
                    AddSpecialEffectTargetUnitBJ("chest", udg_BL_Missile[udg_BL_Times], "Abilities\\Weapons\\VengeanceMissile\\VengeanceMissile.mdl")
                    udg_BL_Effect2[udg_BL_Times] = GetLastCreatedEffectBJ()
                    udg_BL_Speed[udg_BL_Times] = 14.00 + I2R(udg_Difficulty)
                else
                    if udg_BL_Idol then
                        udg_BL_Dmg[udg_BL_Times] = 50.00 * I2R(udg_Difficulty)
                        AddSpecialEffectTargetUnitBJ("chest", udg_BL_Missile[udg_BL_Times], "Abilities\\Weapons\\AncestralGuardianMissile\\AncestralGuardianMissile.mdl")
                        udg_BL_Effect1[udg_BL_Times] = GetLastCreatedEffectBJ()
                        AddSpecialEffectTargetUnitBJ("chest", udg_BL_Missile[udg_BL_Times], "Abilities\\Weapons\\VengeanceMissile\\VengeanceMissile.mdl")
                        udg_BL_Effect2[udg_BL_Times] = GetLastCreatedEffectBJ()
                    else
                        if GetUnitTypeId(GetTriggerUnit()) == 0x68303149 then
                            udg_BL_Dmg[udg_BL_Times] = I2R(udg_CO_Power) * 3.00
                            udg_BL_Dmg[udg_BL_Times] = udg_BL_Dmg[udg_BL_Times] + I2R(udg_CO_Combo)
                            AddSpecialEffectTargetUnitBJ("chest", udg_BL_Missile[udg_BL_Times], "Abilities\\Weapons\\PriestMissile\\PriestMissile.mdl")
                            udg_BL_Effect1[udg_BL_Times] = GetLastCreatedEffectBJ()
                            AddSpecialEffectTargetUnitBJ("chest", udg_BL_Missile[udg_BL_Times], "Abilities\\Weapons\\FaerieDragonMissile\\FaerieDragonMissile.mdl")
                            udg_BL_Effect2[udg_BL_Times] = GetLastCreatedEffectBJ()
                        else
                            udg_BL_Dmg[udg_BL_Times] = 100.00 * I2R(udg_Difficulty)
                            AddSpecialEffectTargetUnitBJ("chest", udg_BL_Missile[udg_BL_Times], "Abilities\\Weapons\\CryptFiendMissile\\CryptFiendMissile.mdl")
                            udg_BL_Effect1[udg_BL_Times] = GetLastCreatedEffectBJ()
                            AddSpecialEffectTargetUnitBJ("chest", udg_BL_Missile[udg_BL_Times], "Abilities\\Spells\\Undead\\DeathCoil\\DeathCoilMissile.mdl")
                            udg_BL_Effect2[udg_BL_Times] = GetLastCreatedEffectBJ()
                        endif
                    endif
                endif
            endif
        endif
    endif
    RemoveLocation(udg_BL_Point[0])
    RemoveLocation(udg_BL_Point[1])
endfunction

function InitTrig_Flying_Missile_Setings
    gg_trg_Flying_Missile_Setings = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Flying_Missile_Setings, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Flying_Missile_Setings, Condition(function Trig_Flying_Missile_Setings_Conditions))
    TriggerAddAction(gg_trg_Flying_Missile_Setings, function Trig_Flying_Missile_Setings_Actions)
endfunction
