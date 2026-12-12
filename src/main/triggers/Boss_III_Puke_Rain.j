trigger gg_trg_Boss_III_Puke_Rain = null

function Trig_Boss_III_Puke_Rain_Actions
    if udg_Boss3Pukes < 20 then
        udg_Boss3Pukes = udg_Boss3Pukes + 1
        udg_Point = GetRectCenter(gg_rct_Boss_3_Spawn)
        CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
        SetUnitUserData(GetLastCreatedUnit(), 33)
        UnitAddAbilityBJ(0x4130354B, GetLastCreatedUnit())
        UnitApplyTimedLifeBJ(3.00, 0x42544C46, GetLastCreatedUnit())
        udg_RandomNumber = GetRandomInt(1, 3)
        if udg_RandomNumber == 1 then
            udg_Point2 = GetRandomLocInRect(gg_rct_Boss_3_Area_Left)
        else
            if udg_RandomNumber == 2 then
                udg_Point2 = GetRandomLocInRect(gg_rct_Boss_3_Area_Center)
            else
                udg_Point2 = GetRandomLocInRect(gg_rct_Boss_3_Area_Right)
            endif
        endif
        IssuePointOrderLocBJ(GetLastCreatedUnit(), "carrionswarm", udg_Point2)
        RemoveLocation(udg_Point)
        RemoveLocation(udg_Point2)
    else
        EnableTrigger(gg_trg_Boss_III_Puke_Rain_Init)
        udg_Boss3Pukes = 0
        DisableTrigger(GetTriggeringTrigger())
    endif
endfunction

function InitTrig_Boss_III_Puke_Rain
    gg_trg_Boss_III_Puke_Rain = CreateTrigger()
    DisableTrigger(gg_trg_Boss_III_Puke_Rain)
    TriggerRegisterTimerEventPeriodic(gg_trg_Boss_III_Puke_Rain, 0.30)
    TriggerAddAction(gg_trg_Boss_III_Puke_Rain, function Trig_Boss_III_Puke_Rain_Actions)
endfunction
