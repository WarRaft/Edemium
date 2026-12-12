trigger gg_trg_Edemium_Portals = null

function Trig_Edemium_Portals_Conditions returns boolean
    return GetUnitTypeId(GetOrderTargetUnit()) == 0x6E303049 and GetTriggerUnit() == udg_Arct
endfunction

function Trig_Edemium_Portals_Func006Func008Func004A
    SetUnitPositionLoc(GetEnumUnit(), udg_D_Point1)
endfunction

function Trig_Edemium_Portals_Func006Func008A
    udg_D_Point1 = GetUnitLoc(GetEnumUnit())
    PanCameraToTimedLocForPlayer(Player(0), udg_D_Point1, 0)
    SetUnitPositionLoc(udg_Arct, udg_D_Point1)
    ForGroupBJ(udg_FollowersGroup, function Trig_Edemium_Portals_Func006Func008Func004A)
    RemoveLocation(udg_D_Point1)
    CinematicFadeBJ(bj_CINEFADETYPE_FADEIN, 1.00, "ReplaceableTextures\\CameraMasks\\White_mask.blp", 0.00, 50.00, 100.00, 0)
    PlaySoundBJ(gg_snd_CatapultDeath1)
    StartTimerBJ(udg_D_TimerPortals, false, 3.00)
    DisableTrigger(GetTriggeringTrigger())
endfunction

function Trig_Edemium_Portals_Actions
    udg_D_Pick = GetUnitsOfTypeIdAll(0x6E303049)
    GroupRemoveUnitSimple(GetOrderTargetUnit(), udg_D_Pick)
    udg_D_Point1 = GetUnitLoc(udg_Arct)
    udg_D_Point2 = GetUnitLoc(GetOrderTargetUnit())
    if DistanceBetweenPoints(udg_D_Point1, udg_D_Point2) < 300.00 then
        RemoveLocation(udg_D_Point1)
        ForGroupBJ(GetRandomSubGroup(1, udg_D_Pick), function Trig_Edemium_Portals_Func006Func008A)
    else
        CreateTextTagUnitBJ("TRIGSTR_4095", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
        SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
        SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
        SetTextTagLifespanBJ(GetLastCreatedTextTag(), 2.00)
        SetTextTagFadepointBJ(GetLastCreatedTextTag(), 1.50)
    endif
    RemoveLocation(udg_D_Point1)
    RemoveLocation(udg_D_Point2)
    DestroyGroup(udg_D_Pick)
endfunction

function InitTrig_Edemium_Portals
    gg_trg_Edemium_Portals = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Edemium_Portals, gg_unit_H000_0004, EVENT_UNIT_ISSUED_TARGET_ORDER)
    TriggerAddCondition(gg_trg_Edemium_Portals, Condition(function Trig_Edemium_Portals_Conditions))
    TriggerAddAction(gg_trg_Edemium_Portals, function Trig_Edemium_Portals_Actions)
endfunction
