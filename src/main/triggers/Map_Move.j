group udg_EM_EventGroup = null
trigger gg_trg_Map_Move = null

function Trig_Map_Move_Func002Func003A
    udg_EM_Target = GetEnumUnit()
endfunction


function Trig_Map_Move_Actions
    UnitRemoveAbilityBJ(0x4130354D, udg_EM_Target)
    if udg_EM_Encounter then
        udg_EM_Encounter = false
        ForGroupBJ(GetRandomSubGroup(1, udg_EM_EventGroup), function Trig_Map_Move_Func002Func003A)
    else
        udg_EM_Target = udg_Target
    endif
    UnitRemoveAbilityBJ(0x4130345A, udg_EM_Target)
    UnitRemoveAbilityBJ(0x4130354E, udg_EM_Target)
    UnitAddAbilityBJ(0x4130354D, udg_EM_Target)
    udg_EM_LevelDiscovered[R2I(GetUnitStateSwap(UNIT_STATE_LIFE, udg_EM_Target))] = 1
    udg_EM_TargetCV = R2I(GetUnitStateSwap(UNIT_STATE_LIFE, udg_EM_Target))
    GroupAddUnitSimple(udg_EM_Target, udg_EM_EventGroup)
    RemoveLocation(udg_TargetPoint)
    udg_TargetPoint = GetUnitLoc(udg_EM_Target)
    udg_Point = GetUnitLoc(udg_EM_Target)
    EnumDestructablesInCircleBJ(50.00, udg_Point, function RemoveEnumDestructable)
    RemoveDestructable(udg_EM_Effect)
    CreateDestructableLoc(0x42303141, udg_TargetPoint, 0.00, 0.30, 0)
    udg_EM_Effect = GetLastCreatedDestructable()
    if GetUnitUserData(udg_EM_Target) == 1 then
        CreateDestructableLoc(0x42303142, udg_Point, 270.00, 12.00, 0)
    else
        if GetUnitUserData(udg_EM_Target) == 2 then
            CreateDestructableLoc(0x42303339, udg_Point, 270.00, 12.00, 0)
        else
            if GetUnitUserData(udg_EM_Target) == 3 then
                CreateDestructableLoc(0x42303143, udg_Point, 270.00, 12.00, 0)
            else
                if GetUnitUserData(udg_EM_Target) == 4 then
                    CreateDestructableLoc(0x42303144, udg_Point, 270.00, 12.00, 0)
                else
                    if GetUnitUserData(udg_EM_Target) == 6 then
                        CreateDestructableLoc(0x42303137, udg_Point, 270.00, 12.00, 0)
                    else
                        if GetUnitUserData(udg_EM_Target) == 71 then
                            CreateDestructableLoc(0x42303145, udg_Point, 270.00, 12.00, 0)
                        else
                            if GetUnitUserData(udg_EM_Target) == 72 then
                                CreateDestructableLoc(0x42303341, udg_Point, 270.00, 12.00, 0)
                            else
                                if GetUnitUserData(udg_EM_Target) == 73 then
                                    CreateDestructableLoc(0x42303138, udg_Point, 270.00, 12.00, 0)
                                else
                                    if GetUnitUserData(udg_EM_Target) == 74 then
                                        CreateDestructableLoc(0x42303342, udg_Point, 270.00, 12.00, 0)
                                    else
                                        CreateDestructableLoc(0x42303139, udg_Point, 270.00, 12.00, 0)
                                    endif
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
    RemoveLocation(udg_Point)
endfunction

function InitTrig_Map_Move
    gg_trg_Map_Move = CreateTrigger()
    TriggerAddAction(gg_trg_Map_Move, function Trig_Map_Move_Actions)
endfunction
