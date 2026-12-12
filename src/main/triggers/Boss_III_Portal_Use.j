trigger gg_trg_Boss_III_Portal_Use = null


function Trig_Boss_III_Portal_Use_Actions
    udg_Point = GetUnitLoc(GetTriggerUnit())
    udg_Point2 = GetUnitLoc(GetOrderTargetUnit())
    if DistanceBetweenPoints(udg_Point, udg_Point2) < 400.00 then
        udg_Boss3Portal = GetOrderTargetUnit()
        StartTimerBJ(udg_Boss3Timer, false, 2.00)
        UnitAddAbility(gg_unit_H000_0004, 0x41303631)
        IssueImmediateOrder( gg_unit_H000_0004, "tranquility" )
        SetUnitFacingToFaceUnitTimed(udg_Arct, GetOrderTargetUnit(), 0)
        StartTimerBJ(udg_Boss3TimerOrder, false, 0.01)
        EnableTrigger(gg_trg_Boss_III_Portal_Timer)
        DestroyLightning(udg_Boss3PortalEffect)
        AddLightningLoc("HWSB", udg_Point, udg_Point2)
        udg_Boss3PortalEffect = bj_lastCreatedLightning
    else
        IssuePointOrderLoc( udg_Arct, "move", udg_Point2 )
        CreateTextTagUnitBJ("TRIGSTR_6240", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
        SetTextTagVelocityBJ(bj_lastCreatedTextTag, 45.00, 90.00)
        SetTextTagPermanent(bj_lastCreatedTextTag, false)
        SetTextTagLifespan(bj_lastCreatedTextTag, 2.00)
        SetTextTagFadepoint(bj_lastCreatedTextTag, 1.50)
    endif
    RemoveLocation(udg_Point)
    RemoveLocation(udg_Point2)
endfunction

function InitTrig_Boss_III_Portal_Use
    gg_trg_Boss_III_Portal_Use = CreateTrigger()
    DisableTrigger(gg_trg_Boss_III_Portal_Use)
    TriggerRegisterUnitEvent(gg_trg_Boss_III_Portal_Use, gg_unit_H000_0004, EVENT_UNIT_ISSUED_TARGET_ORDER)
    TriggerAddCondition(gg_trg_Boss_III_Portal_Use, Condition(function IsOrderTargetPilgrimsPortal))
    TriggerAddAction(gg_trg_Boss_III_Portal_Use, function Trig_Boss_III_Portal_Use_Actions)
endfunction
