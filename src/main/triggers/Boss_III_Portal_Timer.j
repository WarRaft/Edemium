trigger gg_trg_Boss_III_Portal_Timer = null

function Trig_Boss_III_Portal_Timer_Actions
    udg_Point = GetUnitLoc(udg_Boss3Portal)
    CreateNUnitsAtLoc(1, 0x4830314A, Player(1), udg_Point, bj_UNIT_FACING)
    UnitAddAbilityBJ(0x41303345, GetLastCreatedUnit())
    SetUnitVertexColorBJ(GetLastCreatedUnit(), 100, 100, 100, 40.00)
    SetHeroLevelBJ(GetLastCreatedUnit(), GetHeroLevel(udg_Arct), false)
    IssueTargetOrderBJ(GetLastCreatedUnit(), "attack", udg_EM_BossUnit)
    UnitRemoveAbilityBJ(0x41303631, gg_unit_H000_0004)
    RemoveUnit(udg_Boss3Portal)
    udg_Boss3PortalCounter = udg_Boss3PortalCounter - 1
    DestroyLightningBJ(udg_Boss3PortalEffect)
    udg_RandomNumber = GetRandomInt(1, 10)
    if udg_RandomNumber == 1 then
        TransmissionFromUnitWithNameBJ(GetPlayersAll(), GetLastCreatedUnit(), GetUnitName(GetLastCreatedUnit()), gg_snd_TyrandeWarcry1, "TRIGSTR_6249", bj_TIMETYPE_ADD, 0, false)
    else
        if udg_RandomNumber == 2 then
            TransmissionFromUnitWithNameBJ(GetPlayersAll(), GetLastCreatedUnit(), GetUnitName(GetLastCreatedUnit()), gg_snd_TyrandePissed1, "TRIGSTR_6250", bj_TIMETYPE_ADD, 0, false)
        else
            if udg_RandomNumber == 3 then
                TransmissionFromUnitWithNameBJ(GetPlayersAll(), GetLastCreatedUnit(), GetUnitName(GetLastCreatedUnit()), gg_snd_TyrandePissed4, "TRIGSTR_6251", bj_TIMETYPE_ADD, 0, false)
            else
                if udg_RandomNumber == 4 then
                    TransmissionFromUnitWithNameBJ(GetPlayersAll(), GetLastCreatedUnit(), GetUnitName(GetLastCreatedUnit()), gg_snd_TyrandeYes4, "TRIGSTR_6252", bj_TIMETYPE_ADD, 0, false)
                else
                    if udg_RandomNumber == 5 then
                        TransmissionFromUnitWithNameBJ(GetPlayersAll(), GetLastCreatedUnit(), GetUnitName(GetLastCreatedUnit()), gg_snd_ArcherYesAttack4, "TRIGSTR_6253", bj_TIMETYPE_ADD, 0, false)
                    else
                        if udg_RandomNumber == 6 then
                            TransmissionFromUnitWithNameBJ(GetPlayersAll(), GetLastCreatedUnit(), GetUnitName(GetLastCreatedUnit()), gg_snd_HeroWardenYesAttack2, "TRIGSTR_6254", bj_TIMETYPE_ADD, 0, false)
                        else
                            if udg_RandomNumber == 7 then
                                TransmissionFromUnitWithNameBJ(GetPlayersAll(), GetLastCreatedUnit(), GetUnitName(GetLastCreatedUnit()), gg_snd_HeroWardenYesAttack1, "TRIGSTR_6255", bj_TIMETYPE_ADD, 0, false)
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
    CreateNUnitsAtLoc(1, 0x68303039, Player(0), udg_Point, bj_UNIT_FACING)
    RemoveLocation(udg_Point)
    UnitAddAbilityBJ(0x41303545, GetLastCreatedUnit())
    UnitApplyTimedLifeBJ(1.50, 0x42544C46, GetLastCreatedUnit())
    udg_Point = GetUnitLoc(udg_EM_BossUnit)
    IssuePointOrderLocBJ(GetLastCreatedUnit(), "clusterrockets", udg_Point)
    RemoveLocation(udg_Point)
endfunction

function InitTrig_Boss_III_Portal_Timer
    gg_trg_Boss_III_Portal_Timer = CreateTrigger()
    DisableTrigger(gg_trg_Boss_III_Portal_Timer)
    TriggerRegisterTimerExpireEventBJ(gg_trg_Boss_III_Portal_Timer, udg_Boss3Timer)
    TriggerAddAction(gg_trg_Boss_III_Portal_Timer, function Trig_Boss_III_Portal_Timer_Actions)
endfunction
