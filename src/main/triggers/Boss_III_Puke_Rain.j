trigger gg_trg_Boss_III_Puke_Rain = null

function Trig_Boss_III_Puke_Rain_Actions
    if udg_Boss3Pukes < 20 then
        udg_Boss3Pukes = udg_Boss3Pukes + 1
        udg_Point = GetRectCenter(gg_rct_Boss_3_Spawn)
        CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
        SetUnitUserData(bj_lastCreatedUnit, 33)
        UnitAddAbility(bj_lastCreatedUnit, 0x4130354B)
        UnitApplyTimedLife(bj_lastCreatedUnit, 0x42544C46, 3.00)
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
        IssuePointOrderLoc( bj_lastCreatedUnit, "carrionswarm", udg_Point2 )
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
    TriggerRegisterTimerEvent(gg_trg_Boss_III_Puke_Rain, 0.30, true)
    TriggerAddAction(gg_trg_Boss_III_Puke_Rain, function Trig_Boss_III_Puke_Rain_Actions)
endfunction
