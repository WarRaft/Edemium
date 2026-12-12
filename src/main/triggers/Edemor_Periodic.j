trigger gg_trg_Edemor_Periodic = null

function Trig_Edemor_Periodic_Actions
    if udg_ER_Creeps[1] > 0 then
        udg_ER_Creeps[1] = udg_ER_Creeps[1] - 1
        udg_Point = GetRandomLocInRect(gg_rct_Arena_Spawn)
        CreateNUnitsAtLoc(1, udg_D_CreepType[1], Player(11), udg_Point, GetRandomReal(0, 360.00))
        IssueTargetOrder( bj_lastCreatedUnit, "attack", udg_Arct )
        UnitAddAbility(bj_lastCreatedUnit, 0x41303345)
        SetUnitManaPercentBJ(bj_lastCreatedUnit, 100)
        AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Holy_Heal_Small.mdx")
        DestroyEffect(bj_lastCreatedEffect)
        RemoveLocation(udg_Point)
    else
        if udg_ER_Creeps[2] > 0 then
            udg_ER_Creeps[2] = udg_ER_Creeps[2] - 1
            udg_Point = GetRandomLocInRect(gg_rct_Arena_Spawn)
            CreateNUnitsAtLoc(1, udg_D_CreepType[2], Player(11), udg_Point, GetRandomReal(0, 360.00))
            IssueTargetOrder( bj_lastCreatedUnit, "attack", udg_Arct )
            UnitAddAbility(bj_lastCreatedUnit, 0x41303438)
            UnitAddAbility(bj_lastCreatedUnit, 0x41303434)
            UnitAddAbility(bj_lastCreatedUnit, 0x41303345)
            SetUnitManaPercentBJ(bj_lastCreatedUnit, 100)
            AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Holy_Heal_Small.mdx")
            DestroyEffect(bj_lastCreatedEffect)
            RemoveLocation(udg_Point)
        else
            if udg_ER_Creeps[3] > 0 then
                udg_ER_Creeps[3] = udg_ER_Creeps[3] - 1
                udg_Point = GetRandomLocInRect(gg_rct_Arena_Spawn)
                CreateNUnitsAtLoc(1, udg_D_CreepType[3], Player(11), udg_Point, GetRandomReal(0, 360.00))
                IssueTargetOrder( bj_lastCreatedUnit, "attack", udg_Arct )
                UnitAddAbility(bj_lastCreatedUnit, 0x41303436)
                UnitAddAbility(bj_lastCreatedUnit, 0x41303437)
                UnitAddAbility(bj_lastCreatedUnit, 0x41303345)
                SetUnitManaPercentBJ(bj_lastCreatedUnit, 100)
                AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Holy_Heal_Small.mdx")
                DestroyEffect(bj_lastCreatedEffect)
                RemoveLocation(udg_Point)
            else
                if udg_ER_Creeps[4] > 0 then
                    udg_ER_Creeps[4] = udg_ER_Creeps[4] - 1
                    udg_Point = GetRandomLocInRect(gg_rct_Arena_Spawn)
                    CreateNUnitsAtLoc(1, udg_D_CreepType[GetRandomInt(4, 5)], Player(11), udg_Point, GetRandomReal(0, 360.00))
                    IssueTargetOrder( bj_lastCreatedUnit, "attack", udg_Arct )
                    UnitAddAbility(bj_lastCreatedUnit, 0x41303455)
                    UnitAddAbility(bj_lastCreatedUnit, 0x41303451)
                    UnitAddAbility(bj_lastCreatedUnit, 0x41303345)
                    SetUnitManaPercentBJ(bj_lastCreatedUnit, 100)
                    AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\Holy_Heal_Small.mdx")
                    DestroyEffect(bj_lastCreatedEffect)
                    RemoveLocation(udg_Point)
                else
                    ConditionalTriggerExecute(gg_trg_Gen_Creeps_Skills)
                    DisableTrigger(GetTriggeringTrigger())
                endif
            endif
        endif
    endif
endfunction

function InitTrig_Edemor_Periodic
    gg_trg_Edemor_Periodic = CreateTrigger()
    DisableTrigger(gg_trg_Edemor_Periodic)
    TriggerRegisterTimerEvent(gg_trg_Edemor_Periodic, 0.20, true)
    TriggerAddAction(gg_trg_Edemor_Periodic, function Trig_Edemor_Periodic_Actions)
endfunction
