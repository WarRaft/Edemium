integer udg_CreepSpellType = 0
trigger gg_trg_Creep_Skills = null


function Trig_Creep_Skills_Func003Func010A
    if GetOwningPlayer(GetEnumUnit()) == Player(0) or GetOwningPlayer(GetEnumUnit()) == Player(1) then
        udg_AbilityPower = 40.00 * I2R(udg_Difficulty)
        UnitDamageTargetBJ(GetTriggerUnit(), GetEnumUnit(), udg_AbilityPower, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_MAGIC)
        if udg_CreepSpellType == 3 then
            udg_Point = GetUnitLoc(GetEnumUnit())
            CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
            UnitAddAbilityBJ(0x41303143, GetLastCreatedUnit())
            UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
            IssueTargetOrderBJ(GetLastCreatedUnit(), "entanglingroots", udg_Arct)
            RemoveLocation(udg_Point)
        endif
    else
        if udg_CreepSpellType == 4 and GetOwningPlayer(GetEnumUnit()) == Player(11) then
            udg_AbilityPower = 50.00 * I2R(udg_Difficulty)
            SetUnitLifeBJ(GetEnumUnit(), GetUnitStateSwap(UNIT_STATE_LIFE, GetEnumUnit()) + udg_AbilityPower)
        endif
    endif
endfunction

function Trig_Creep_Skills_Func003Func012Func001Func001Func001Func002Func001Func003A
    if GetOwningPlayer(GetEnumUnit()) == Player(0) or GetOwningPlayer(GetEnumUnit()) == Player(1) then
        udg_AbilityPower = 50.00 * I2R(udg_Difficulty)
        UnitDamageTargetBJ(GetTriggerUnit(), GetEnumUnit(), udg_AbilityPower, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_MAGIC)
    endif
endfunction


function Trig_Creep_Skills_Func003Func012Func001Func006A
    if GetOwningPlayer(GetEnumUnit()) == Player(0) or GetOwningPlayer(GetEnumUnit()) == Player(1) then
        udg_AbilityPower = 60.00 * I2R(udg_Difficulty)
        UnitDamageTargetBJ(GetTriggerUnit(), GetEnumUnit(), udg_AbilityPower, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL)
        CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())], bj_UNIT_FACING)
        UnitAddAbilityBJ(0x41303457, GetLastCreatedUnit())
        UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
        IssueImmediateOrderBJ(GetLastCreatedUnit(), "roar")
    endif
endfunction

function Trig_Creep_Skills_Func003Func012Func006A
    if GetOwningPlayer(GetEnumUnit()) == Player(0) or GetOwningPlayer(GetEnumUnit()) == Player(1) then
        udg_AbilityPower = 60.00 * I2R(udg_Difficulty)
        UnitDamageTargetBJ(GetTriggerUnit(), GetEnumUnit(), udg_AbilityPower, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL)
        if GetUnitTypeId(GetTriggerUnit()) == 0x6E303030 or GetUnitTypeId(GetTriggerUnit()) == 0x6E303052 then
            udg_Point = GetUnitLoc(GetEnumUnit())
            CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
            UnitAddAbilityBJ(0x41303230, GetLastCreatedUnit())
            UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
            IssueTargetOrderBJ(GetLastCreatedUnit(), "firebolt", GetEnumUnit())
            if GetOwningPlayer(GetEnumUnit()) == Player(0) then
                CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 1.50, "ReplaceableTextures\\CameraMasks\\HazeAndFogFilter_Mask.blp", 0.00, 70.00, 100.00, 0.00)
            endif
            RemoveLocation(udg_Point)
        endif
        if GetUnitTypeId(GetTriggerUnit()) == 0x6E303050 or GetUnitTypeId(GetTriggerUnit()) == 0x4E303132 then
            udg_Point = GetUnitLoc(udg_Arct)
            CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
            RemoveLocation(udg_Point)
            UnitAddAbilityBJ(0x41303637, GetLastCreatedUnit())
            UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
            IssueTargetOrderBJ(GetLastCreatedUnit(), "acidbomb", udg_Arct)
        endif
    endif
endfunction

function Trig_Creep_Skills_Actions
    DestroyEffectBJ(udg_CreepCastEffect[GetUnitUserData(GetTriggerUnit())])
    if GetSpellAbilityId() == 0x41303139 then
        udg_Point = GetUnitLoc(GetTriggerUnit())
        CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
        RemoveLocation(udg_Point)
        UnitApplyTimedLifeBJ(1.00, 0x42544C46, GetLastCreatedUnit())
        if GetUnitTypeId(GetTriggerUnit()) == 0x6E303035 or GetUnitTypeId(GetTriggerUnit()) == 0x6E30304A then
            UnitAddAbilityBJ(0x41303355, GetLastCreatedUnit())
            udg_CreepSpellType = 1
        else
            if GetUnitTypeId(GetTriggerUnit()) == 0x6E303033 then
                UnitAddAbilityBJ(0x4130334E, GetLastCreatedUnit())
                udg_CreepSpellType = 2
            else
                if GetUnitTypeId(GetTriggerUnit()) == 0x6E30304E or GetUnitTypeId(GetTriggerUnit()) == 0x4E303133 then
                    UnitAddAbilityBJ(0x41303142, GetLastCreatedUnit())
                    udg_CreepSpellType = 3
                else
                    if GetUnitTypeId(GetTriggerUnit()) == 0x6E303041 then
                        UnitAddAbilityBJ(0x41303545, GetLastCreatedUnit())
                        udg_CreepSpellType = 4
                    endif
                endif
            endif
        endif
        IssuePointOrderLocBJ(GetLastCreatedUnit(), "clusterrockets", udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())])
        TriggerSleepAction(0.70)
        if udg_CreepSpellType == 3 then
            udg_UnitGroup = GetUnitsInRangeOfLocAll(140.00, udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())])
        else
            udg_UnitGroup = GetUnitsInRangeOfLocAll(250.00, udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())])
            if udg_CreepSpellType == 4 then
                AddSpecialEffectLocBJ(udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())], "Abilities\\Spells\\Human\\HolyBolt\\HolyBoltSpecialArt.mdl")
                DestroyEffectBJ(GetLastCreatedEffectBJ())
            else
                if udg_CreepSpellType == 2 then
                    AddSpecialEffectLocBJ(udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())], "war3mapImported\\ShadowAssault.mdx")
                    DestroyEffectBJ(GetLastCreatedEffectBJ())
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
            udg_UnitGroup = GetUnitsInRangeOfLocAll(150.00, udg_Creep_Strike_Point[GetUnitUserData(GetTriggerUnit())])
            AddSpecialEffectLocBJ(udg_Creep_Strike_Point[GetUnitUserData(GetTriggerUnit())], "Abilities\\Spells\\Orc\\FeralSpirit\\feralspirittarget.mdl")
            DestroyEffectBJ(GetLastCreatedEffectBJ())
            RemoveLocation(udg_Creep_Strike_Point[GetUnitUserData(GetTriggerUnit())])
            ForGroupBJ(udg_UnitGroup, function Trig_Creep_Skills_Func003Func012Func006A)
            DestroyGroup(udg_UnitGroup)
        else
            if GetSpellAbilityId() == 0x41303456 then
                udg_UnitGroup = GetUnitsInRangeOfLocAll(120.00, udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())])
                AddSpecialEffectLocBJ(udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())], "Abilities\\Spells\\Orc\\FeralSpirit\\feralspirittarget.mdl")
                DestroyEffectBJ(GetLastCreatedEffectBJ())
                SetUnitPositionLoc(GetTriggerUnit(), udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())])
                ForGroupBJ(udg_UnitGroup, function Trig_Creep_Skills_Func003Func012Func001Func006A)
                RemoveLocation(udg_Creep_Cast_Point[GetUnitUserData(GetTriggerUnit())])
            else
                if GetSpellAbilityId() == 0x4130354C or GetSpellAbilityId() == 0x41303546 then
                    udg_Point = GetUnitLoc(GetTriggerUnit())
                    CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
                    UnitAddAbilityBJ(0x4130354B, GetLastCreatedUnit())
                    UnitApplyTimedLifeBJ(3.00, 0x42544C46, GetLastCreatedUnit())
                    udg_Point2 = GetUnitLoc(GetSpellTargetUnit())
                    IssuePointOrderLocBJ(GetLastCreatedUnit(), "carrionswarm", udg_Point2)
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
                            UnitAddAbilityBJ(0x41303535, GetTriggerUnit())
                        else
                            if GetUnitUserData(GetTriggerUnit()) == 72 then
                                SetUnitUserData(GetTriggerUnit(), 73)
                                UnitRemoveAbilityBJ(0x41303535, GetTriggerUnit())
                                UnitAddAbilityBJ(0x41303536, GetTriggerUnit())
                            else
                                if GetUnitUserData(GetTriggerUnit()) == 73 then
                                    UnitRemoveAbilityBJ(0x41303536, GetTriggerUnit())
                                    UnitAddAbilityBJ(0x41303539, GetTriggerUnit())
                                endif
                            endif
                        endif
                    else
                        if GetSpellAbilityId() == 0x41303356 then
                            udg_Point = GetUnitLoc(GetTriggerUnit())
                            SetTerrainTypeBJ(udg_Point, 0x43706F73, -1, 2, 0)
                            AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Blight Missile.mdx")
                            DestroyEffectBJ(GetLastCreatedEffectBJ())
                            udg_UnitGroup = GetUnitsInRangeOfLocAll(150.00, udg_Point)
                            ForGroupBJ(udg_UnitGroup, function Trig_Creep_Skills_Func003Func012Func001Func001Func001Func002Func001Func003A)
                            RemoveLocation(udg_Point)
                        else
                            if GetSpellAbilityId() == 0x41303641 then
                                udg_Point = GetUnitLoc(GetTriggerUnit())
                                udg_UnitGroup = GetUnitsInRangeOfLocAll(150.00, udg_Point)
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
