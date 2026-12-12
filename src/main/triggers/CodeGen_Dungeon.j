trigger gg_trg_CodeGen_Dungeon = null


function Trig_CodeGen_Dungeon_Actions
    udg_Point = GetUnitLoc(udg_Target)
    EnumDestructablesInCircleBJ(50.00, udg_Point, function RemoveEnumDestructable)
    if GetUnitUserData(udg_Target) == 1 then
        CreateDestructableLoc(0x42303142, udg_Point, 270.00, 12.00, 0)
    else
        if GetUnitUserData(udg_Target) == 3 then
            CreateDestructableLoc(0x42303143, udg_Point, 270.00, 12.00, 0)
        else
            if GetUnitUserData(udg_Target) == 4 then
                CreateDestructableLoc(0x42303144, udg_Point, 270.00, 12.00, 0)
            else
                if GetUnitUserData(udg_Target) == 6 then
                    CreateDestructableLoc(0x42303137, udg_Point, 270.00, 12.00, 0)
                else
                    if GetUnitUserData(udg_Target) == 71 then
                        CreateDestructableLoc(0x42303145, udg_Point, 270.00, 12.00, 0)
                    else
                        if GetUnitUserData(udg_Target) == 72 then
                            CreateDestructableLoc(0x42303341, udg_Point, 270.00, 12.00, 0)
                        else
                            if GetUnitUserData(udg_Target) == 73 then
                                CreateDestructableLoc(0x42303138, udg_Point, 270.00, 12.00, 0)
                            else
                                if GetUnitUserData(udg_Target) == 74 then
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
    RemoveLocation(udg_Point)
endfunction

function InitTrig_CodeGen_Dungeon
    gg_trg_CodeGen_Dungeon = CreateTrigger()
    TriggerAddAction(gg_trg_CodeGen_Dungeon, function Trig_CodeGen_Dungeon_Actions)
endfunction
