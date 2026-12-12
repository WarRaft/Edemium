integer udg_CreepSpellType = 0
trigger gg_trg_Creep_Skills = null


function Trig_Creep_Skills_Func003Func010A
    if GetOwningPlayer(GetEnumUnit()) == Player(0) or GetOwningPlayer(GetEnumUnit()) == Player(1) then
        udg_AbilityPower = 40.00 * I2R(udg_Difficulty)
        UnitDamageTarget(GetTriggerUnit(), GetEnumUnit(), udg_AbilityPower, true, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_MAGIC, WEAPON_TYPE_WHOKNOWS)
        if udg_CreepSpellType == 3 then
            udg_Point = GetUnitLoc(GetEnumUnit())
            CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
            UnitAddAbility(bj_lastCreatedUnit, 0x41303143)
            UnitApplyTimedLife(bj_lastCreatedUnit, 0x42544C46, 1.00)
            IssueTargetOrder( bj_lastCreatedUnit, "entanglingroots", udg_Arct )
            RemoveLocation(udg_Point)
        endif
    else
        if udg_CreepSpellType == 4 and GetOwningPlayer(GetEnumUnit()) == Player(11) then
            udg_AbilityPower = 50.00 * I2R(udg_Difficulty)
            SetUnitLifeBJ(GetEnumUnit(), GetUnitState(GetEnumUnit(), UNIT_STATE_LIFE) + udg_AbilityPower)
        endif
    endif
endfunction

function Trig_Creep_Skills_Func003Func012Func001Func001Func001Func002Func001Func003A
    if GetOwningPlayer(GetEnumUnit()) == Player(0) or GetOwningPlayer(GetEnumUnit()) == Player(1) then
        udg_AbilityPower = 50.00 * I2R(udg_Difficulty)
        UnitDamageTarget(GetTriggerUnit(), GetEnumUnit(), udg_AbilityPower, true, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_MAGIC, WEAPON_TYPE_WHOKNOWS)
    endif
endfunction


function Trig_Creep_Skills_Func003Func012Func001Func006A
    if GetOwningPlayer(GetEnumUnit()) == Player(0) or GetOwningPlayer(GetEnumUnit()) == Player(1) then
        udg_AbilityPower = 60.00 * I2R(udg_Difficulty)
        UnitDamageTarget(GetTriggerUnit(), GetEnumUnit(), udg_AbilityPower, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
        CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())], bj_UNIT_FACING)
        UnitAddAbility(bj_lastCreatedUnit, 0x41303457)
        UnitApplyTimedLife(bj_lastCreatedUnit, 0x42544C46, 1.00)
        IssueImmediateOrder( bj_lastCreatedUnit, "roar" )
    endif
endfunction

function Trig_Creep_Skills_Func003Func012Func006A
    if GetOwningPlayer(GetEnumUnit()) == Player(0) or GetOwningPlayer(GetEnumUnit()) == Player(1) then
        udg_AbilityPower = 60.00 * I2R(udg_Difficulty)
        UnitDamageTarget(GetTriggerUnit(), GetEnumUnit(), udg_AbilityPower, true, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
        if GetUnitTypeId(GetTriggerUnit()) == 0x6E303030 or GetUnitTypeId(GetTriggerUnit()) == 0x6E303052 then
            udg_Point = GetUnitLoc(GetEnumUnit())
            CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
            UnitAddAbility(bj_lastCreatedUnit, 0x41303230)
            UnitApplyTimedLife(bj_lastCreatedUnit, 0x42544C46, 1.00)
            IssueTargetOrder( bj_lastCreatedUnit, "firebolt", GetEnumUnit() )
            if GetOwningPlayer(GetEnumUnit()) == Player(0) then
                CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 1.50, "ReplaceableTextures\\CameraMasks\\HazeAndFogFilter_Mask.blp", 0.00, 70.00, 100.00, 0.00)
            endif
            RemoveLocation(udg_Point)
        endif
        if GetUnitTypeId(GetTriggerUnit()) == 0x6E303050 or GetUnitTypeId(GetTriggerUnit()) == 0x4E303132 then
            udg_Point = GetUnitLoc(udg_Arct)
            CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
            RemoveLocation(udg_Point)
            UnitAddAbility(bj_lastCreatedUnit, 0x41303637)
            UnitApplyTimedLife(bj_lastCreatedUnit, 0x42544C46, 1.00)
            IssueTargetOrder( bj_lastCreatedUnit, "acidbomb", udg_Arct )
        endif
    endif
endfunction

function Trig_Creep_Skills_Actions
    DestroyEffect(udg_CreepCastEffect[GetUnitUserData(GetTriggerUnit())])
    if GetSpellAbilityId() == 0x41303139 then
        udg_Point = GetUnitLoc(GetTriggerUnit())
        CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
        RemoveLocation(udg_Point)
        UnitApplyTimedLife(bj_lastCreatedUnit, 0x42544C46, 1.00)
        if GetUnitTypeId(GetTriggerUnit()) == 0x6E303035 or GetUnitTypeId(GetTriggerUnit()) == 0x6E30304A then
            UnitAddAbility(bj_lastCreatedUnit, 0x41303355)
            udg_CreepSpellType = 1
        else
            if GetUnitTypeId(GetTriggerUnit()) == 0x6E303033 then
                UnitAddAbility(bj_lastCreatedUnit, 0x4130334E)
                udg_CreepSpellType = 2
            else
                if GetUnitTypeId(GetTriggerUnit()) == 0x6E30304E or GetUnitTypeId(GetTriggerUnit()) == 0x4E303133 then
                    UnitAddAbility(bj_lastCreatedUnit, 0x41303142)
                    udg_CreepSpellType = 3
                else
                    if GetUnitTypeId(GetTriggerUnit()) == 0x6E303041 then
                        UnitAddAbility(bj_lastCreatedUnit, 0x41303545)
                        udg_CreepSpellType = 4
                    endif
                endif
            endif
        endif
        IssuePointOrderLoc( bj_lastCreatedUnit, "clusterrockets", udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())] )
        TriggerSleepAction(0.70)
        if udg_CreepSpellType == 3 then
            udg_UnitGroup = GetUnitsInRangeOfLocMatching(140.00, udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())], null)
        else
            udg_UnitGroup = GetUnitsInRangeOfLocMatching(250.00, udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())], null)
            if udg_CreepSpellType == 4 then
                AddSpecialEffectLocBJ(udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())], "Abilities\\Spells\\Human\\HolyBolt\\HolyBoltSpecialArt.mdl")
                DestroyEffect(bj_lastCreatedEffect)
            else
                if udg_CreepSpellType == 2 then
                    AddSpecialEffectLocBJ(udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())], "war3mapImported\\ShadowAssault.mdx")
                    DestroyEffect(bj_lastCreatedEffect)
                else
                    if udg_CreepSpellType == 1 then
                        SetTerrainTypeBJ(udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())], 0x43706F73, -1, 1, 0)
                    endif
                endif
            endif
        endif
        RemoveLocation(udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())])
        ForGroupBJ(udg_UnitGroup, function Trig_Creep_Skills_Func003Func010A)
        DestroyGroup(udg_UnitGroup)
    else
        if GetSpellAbilityId() == 0x41303232 then
            udg_UnitGroup = GetUnitsInRangeOfLocMatching(150.00, udg_Creep_Strike_Point[GetUnitUserData(GetTriggerUnit())], null)
            AddSpecialEffectLocBJ(udg_Creep_Strike_Point[GetUnitUserData(GetTriggerUnit())], "Abilities\\Spells\\Orc\\FeralSpirit\\feralspirittarget.mdl")
            DestroyEffect(bj_lastCreatedEffect)
            RemoveLocation(udg_Creep_Strike_Point[GetUnitUserData(GetTriggerUnit())])
            ForGroupBJ(udg_UnitGroup, function Trig_Creep_Skills_Func003Func012Func006A)
            DestroyGroup(udg_UnitGroup)
        else
            if GetSpellAbilityId() == 0x41303456 then
                udg_UnitGroup = GetUnitsInRangeOfLocMatching(120.00, udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())], null)
                AddSpecialEffectLocBJ(udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())], "Abilities\\Spells\\Orc\\FeralSpirit\\feralspirittarget.mdl")
                DestroyEffect(bj_lastCreatedEffect)
                SetUnitPositionLoc(GetTriggerUnit(), udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())])
                ForGroupBJ(udg_UnitGroup, function Trig_Creep_Skills_Func003Func012Func001Func006A)
                RemoveLocation(udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())])
            else
                if GetSpellAbilityId() == 0x4130354C or GetSpellAbilityId() == 0x41303546 then
                    udg_Point = GetUnitLoc(GetTriggerUnit())
                    CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
                    UnitAddAbility(bj_lastCreatedUnit, 0x4130354B)
                    UnitApplyTimedLife(bj_lastCreatedUnit, 0x42544C46, 3.00)
                    udg_Point2 = GetUnitLoc(GetSpellTargetUnit())
                    IssuePointOrderLoc( bj_lastCreatedUnit, "carrionswarm", udg_Point2 )
                    RemoveLocation(udg_Point)
                    RemoveLocation(udg_Point2)
                    if GetSpellAbilityId() == 0x41303546 then
                        udg_BL_Idol = true
                    else
                        udg_BL_Idol = false
                    endif
                else
                    if GetSpellAbilityId() == 0x41303541 then
                        if GetUnitUserData(GetTriggerUnit()) == 71 then
                            SetUnitUserData(GetTriggerUnit(), 72)
                            UnitAddAbility(GetTriggerUnit(), 0x41303535)
                        else
                            if GetUnitUserData(GetTriggerUnit()) == 72 then
                                SetUnitUserData(GetTriggerUnit(), 73)
                                UnitRemoveAbility(GetTriggerUnit(), 0x41303535)
                                UnitAddAbility(GetTriggerUnit(), 0x41303536)
                            else
                                if GetUnitUserData(GetTriggerUnit()) == 73 then
                                    UnitRemoveAbility(GetTriggerUnit(), 0x41303536)
                                    UnitAddAbility(GetTriggerUnit(), 0x41303539)
                                endif
                            endif
                        endif
                    else
                        if GetSpellAbilityId() == 0x41303356 then
                            udg_Point = GetUnitLoc(GetTriggerUnit())
                            SetTerrainTypeBJ(udg_Point, 0x43706F73, -1, 2, 0)
                            AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Blight Missile.mdx")
                            DestroyEffect(bj_lastCreatedEffect)
                            udg_UnitGroup = GetUnitsInRangeOfLocMatching(150.00, udg_Point, null)
                            ForGroupBJ(udg_UnitGroup, function Trig_Creep_Skills_Func003Func012Func001Func001Func001Func002Func001Func003A)
                            RemoveLocation(udg_Point)
                        else
                            if GetSpellAbilityId() == 0x41303641 then
                                udg_Point = GetUnitLoc(GetTriggerUnit())
                                udg_UnitGroup = GetUnitsInRangeOfLocMatching(150.00, udg_Point, null)
                                ForGroupBJ(udg_UnitGroup, function Trig_Creep_Skills_Func003Func012Func001Func001Func001Func002Func001Func003A)
                                RemoveLocation(udg_Point)
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
endfunction

function InitTrig_Creep_Skills
    gg_trg_Creep_Skills = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_Creep_Skills, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_Creep_Skills, Condition(function IsTriggerUnitCreep))
    TriggerAddAction(gg_trg_Creep_Skills, function Trig_Creep_Skills_Actions)
endfunction
