trigger gg_trg_Dungeon_Battle_Portal = null


function Trig_Dungeon_Battle_Portal_Actions
    udg_Point = GetUnitLoc(GetOrderTargetUnit())
    udg_Point2 = GetUnitLoc(udg_Arct)
    if DistanceBetweenPoints(udg_Point, udg_Point2) < 300.00 then
        AddSpecialEffectLocBJ(udg_Point, "war3mapImported\\BlinkCaster.mdx")
        DestroyEffect(bj_lastCreatedEffect)
        RemoveUnit(GetOrderTargetUnit())
        CreateNUnitsAtLoc(1, 0x48303053, Player(1), udg_Point, bj_UNIT_FACING)
        GroupAddUnitSimple(bj_lastCreatedUnit, udg_FollowersGroup)
        SetHeroLevelBJ(bj_lastCreatedUnit, udg_Difficulty, false)
        SuspendHeroXPBJ(false, bj_lastCreatedUnit)
        EnableTrigger(gg_trg_Follower_Movement)
        udg_RandomNumber = GetRandomInt(1, 9)
        if udg_RandomNumber == 1 then
            TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, bj_lastCreatedUnit, GetUnitName(bj_lastCreatedUnit), gg_snd_HeroPaladinYesAttack1, "TRIGSTR_6696", bj_TIMETYPE_ADD, 0, false)
        else
            if udg_RandomNumber == 2 then
                TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, bj_lastCreatedUnit, GetUnitName(bj_lastCreatedUnit), gg_snd_HeroPaladinYesAttack2, "TRIGSTR_6695", bj_TIMETYPE_ADD, 0, false)
            else
                if udg_RandomNumber == 3 then
                    TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, bj_lastCreatedUnit, GetUnitName(bj_lastCreatedUnit), gg_snd_HeroPaladinYesAttack3, "TRIGSTR_6694", bj_TIMETYPE_ADD, 0, false)
                else
                    if udg_RandomNumber == 4 then
                        TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, bj_lastCreatedUnit, GetUnitName(bj_lastCreatedUnit), gg_snd_ArthasWhat1, "TRIGSTR_6693", bj_TIMETYPE_ADD, 0, false)
                    else
                        if udg_RandomNumber == 5 then
                            TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, bj_lastCreatedUnit, GetUnitName(bj_lastCreatedUnit), gg_snd_PriestYesAttack3, "TRIGSTR_6692", bj_TIMETYPE_ADD, 0, false)
                        else
                            if udg_RandomNumber == 6 then
                                TransmissionFromUnitWithNameBJ(bj_FORCE_ALL_PLAYERS, bj_lastCreatedUnit, GetUnitName(bj_lastCreatedUnit), gg_snd_FootmanYesAttack3, "TRIGSTR_6691", bj_TIMETYPE_ADD, 0, false)
                            endif
                        endif
                    endif
                endif
            endif
        endif
    else
        IssuePointOrderLoc( udg_Arct, "move", udg_Point )
        if GetRandomInt(1, 2) == 1 then
            CreateTextTagUnitBJ("TRIGSTR_6685", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
        else
            CreateTextTagUnitBJ("TRIGSTR_6684", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
        endif
        SetTextTagVelocityBJ(bj_lastCreatedTextTag, 45.00, 90.00)
        SetTextTagPermanent(bj_lastCreatedTextTag, false)
        SetTextTagLifespan(bj_lastCreatedTextTag, 2.00)
        SetTextTagFadepoint(bj_lastCreatedTextTag, 1.50)
    endif
    RemoveLocation(udg_Point)
    RemoveLocation(udg_Point2)
endfunction

function InitTrig_Dungeon_Battle_Portal
    gg_trg_Dungeon_Battle_Portal = CreateTrigger()
    DisableTrigger(gg_trg_Dungeon_Battle_Portal)
    TriggerRegisterUnitEvent(gg_trg_Dungeon_Battle_Portal, gg_unit_H000_0004, EVENT_UNIT_ISSUED_TARGET_ORDER)
    TriggerAddCondition(gg_trg_Dungeon_Battle_Portal, Condition(function IsOrderTargetPilgrimsPortal))
    TriggerAddAction(gg_trg_Dungeon_Battle_Portal, function Trig_Dungeon_Battle_Portal_Actions)
endfunction
