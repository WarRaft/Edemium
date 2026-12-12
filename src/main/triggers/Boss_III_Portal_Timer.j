trigger gg_trg_Boss_III_Portal_Timer = null

function Trig_Boss_III_Portal_Timer_Actions
    udg_Point = GetUnitLoc(udg_Boss3Portal)
    CreateNUnitsAtLoc(1, 0x4830314A, Player(1), udg_Point, bj_UNIT_FACING)
    UnitAddAbility(bj_lastCreatedUnit, 0x41303345)
    SetUnitVertexColorBJ(bj_lastCreatedUnit, 100, 100, 100, 40.00)
    SetHeroLevelBJ(bj_lastCreatedUnit, GetHeroLevel(udg_Arct), false)
    IssueTargetOrder( bj_lastCreatedUnit, "attack", udg_EM_BossUnit )
    UnitRemoveAbility(gg_unit_H000_0004, 0x41303631)
    RemoveUnit(udg_Boss3Portal)
    udg_Boss3PortalCounter = udg_Boss3PortalCounter - 1
    DestroyLightning(udg_Boss3PortalEffect)
    udg_RandomNumber = GetRandomInt(1, 10)
    if udg_RandomNumber == 1 then
        TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, bj_lastCreatedUnit, GetUnitName(bj_lastCreatedUnit), gg_snd_TyrandeWarcry1, "TRIGSTR_6249", bj_TIMETYPE_ADD, 0, false)
    else
        if udg_RandomNumber == 2 then
            TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, bj_lastCreatedUnit, GetUnitName(bj_lastCreatedUnit), gg_snd_TyrandePissed1, "TRIGSTR_6250", bj_TIMETYPE_ADD, 0, false)
        else
            if udg_RandomNumber == 3 then
                TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, bj_lastCreatedUnit, GetUnitName(bj_lastCreatedUnit), gg_snd_TyrandePissed4, "TRIGSTR_6251", bj_TIMETYPE_ADD, 0, false)
            else
                if udg_RandomNumber == 4 then
                    TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, bj_lastCreatedUnit, GetUnitName(bj_lastCreatedUnit), gg_snd_TyrandeYes4, "TRIGSTR_6252", bj_TIMETYPE_ADD, 0, false)
                else
                    if udg_RandomNumber == 5 then
                        TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, bj_lastCreatedUnit, GetUnitName(bj_lastCreatedUnit), gg_snd_ArcherYesAttack4, "TRIGSTR_6253", bj_TIMETYPE_ADD, 0, false)
                    else
                        if udg_RandomNumber == 6 then
                            TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, bj_lastCreatedUnit, GetUnitName(bj_lastCreatedUnit), gg_snd_HeroWardenYesAttack2, "TRIGSTR_6254", bj_TIMETYPE_ADD, 0, false)
                        else
                            if udg_RandomNumber == 7 then
                                TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, bj_lastCreatedUnit, GetUnitName(bj_lastCreatedUnit), gg_snd_HeroWardenYesAttack1, "TRIGSTR_6255", bj_TIMETYPE_ADD, 0, false)
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
    CreateNUnitsAtLoc(1, 0x68303039, Player(0), udg_Point, bj_UNIT_FACING)
    RemoveLocation(udg_Point)
    UnitAddAbility(bj_lastCreatedUnit, 0x41303545)
    UnitApplyTimedLife(bj_lastCreatedUnit, 0x42544C46, 1.50)
    udg_Point = GetUnitLoc(udg_EM_BossUnit)
    IssuePointOrderLoc( bj_lastCreatedUnit, "clusterrockets", udg_Point )
    RemoveLocation(udg_Point)
endfunction

function InitTrig_Boss_III_Portal_Timer
    gg_trg_Boss_III_Portal_Timer = CreateTrigger()
    DisableTrigger(gg_trg_Boss_III_Portal_Timer)
    TriggerRegisterTimerExpireEvent(gg_trg_Boss_III_Portal_Timer, udg_Boss3Timer)
    TriggerAddAction(gg_trg_Boss_III_Portal_Timer, function Trig_Boss_III_Portal_Timer_Actions)
endfunction
