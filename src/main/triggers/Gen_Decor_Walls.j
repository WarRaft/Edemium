trigger gg_trg_Gen_Decor_Walls = null

function Trig_Gen_Decor_Walls_Actions
    udg_RandomNumber = GetRandomInt(1, 9)
    if udg_D_WallType == 1 then
        if udg_RandomNumber == 1 then
            if not (udg_D_Torches == 5) then
                udg_D_Torches = udg_D_Torches + 1
                CreateDestructableLoc(0x42303051, udg_D_PointOffset, 0.00, 1.80, 0)
            endif
        else
            if udg_RandomNumber == 2 then
                CreateDestructableLoc(0x4230304C, udg_D_PointOffset, 90.00, 2.30, 0)
            else
                if udg_RandomNumber == 3 then
                    CreateDestructableLoc(0x4230304D, udg_D_PointOffset, 90.00, 2.70, 0)
                    if GetRandomInt(1, 2) == 1 then
                        CreateDestructableLoc(0x4230304F, udg_D_PointOffset, GetRandomReal(0, 360.00), 1.30, 0)
                    else
                        CreateDestructableLoc(0x4230304E, udg_D_PointOffset, GetRandomReal(0, 360.00), 1.00, 0)
                    endif
                else
                    if udg_RandomNumber == 4 then
                        CreateDestructableLoc(0x4230304B, udg_D_PointOffset, 0.00, 2.40, 0)
                    else
                        if udg_RandomNumber == 5 then
                            CreateDestructableLoc(0x42303052, udg_D_PointOffset, 90.00, 2.40, 0)
                        else
                            if GetBooleanOr(udg_RandomNumber == 6, udg_RandomNumber == 7) then
                                udg_Point = OffsetLocation(udg_D_PointOffset, 30.00, 0.00)
                                CreateDestructableLoc(0x42303053, udg_Point, 0.00, 0.90, 0)
                                RemoveLocation(udg_Point)
                            else
                                if udg_RandomNumber == 8 then
                                    CreateDestructableLoc(0x42303135, udg_D_PointOffset, 90.00, 1.50, 0)
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
    if udg_D_WallType == 2 then
        if udg_RandomNumber == 1 then
            if not (udg_D_Torches == 5) then
                udg_D_Torches = udg_D_Torches + 1
                CreateDestructableLoc(0x42303051, udg_D_PointOffset, 270.00, 1.80, 0)
            endif
        else
            if udg_RandomNumber == 2 then
                CreateDestructableLoc(0x4230304C, udg_D_PointOffset, 0.00, 2.30, 0)
            else
                if udg_RandomNumber == 3 then
                    CreateDestructableLoc(0x4230304D, udg_D_PointOffset, 0.00, 2.70, 0)
                    if GetRandomInt(1, 2) == 1 then
                        CreateDestructableLoc(0x4230304F, udg_D_PointOffset, GetRandomReal(0, 360.00), 1.30, 0)
                    else
                        CreateDestructableLoc(0x4230304E, udg_D_PointOffset, GetRandomReal(0, 360.00), 1.00, 0)
                    endif
                else
                    if udg_RandomNumber == 4 then
                        CreateDestructableLoc(0x4230304B, udg_D_PointOffset, 270.00, 2.40, 0)
                    else
                        if udg_RandomNumber == 5 then
                            CreateDestructableLoc(0x42303052, udg_D_PointOffset, 180.00, 2.40, 0)
                        else
                            if GetBooleanOr(udg_RandomNumber == 6, udg_RandomNumber == 7) then
                                udg_Point = OffsetLocation(udg_D_PointOffset, 0.00, -30.00)
                                CreateDestructableLoc(0x42303053, udg_Point, 270.00, 0.90, 0)
                                RemoveLocation(udg_Point)
                            else
                                if udg_RandomNumber == 8 then
                                    CreateDestructableLoc(0x42303135, udg_D_PointOffset, 0.00, 1.50, 0)
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
    if udg_D_WallType == 3 then
        if udg_RandomNumber == 1 then
            if not (udg_D_Torches == 5) then
                udg_D_Torches = udg_D_Torches + 1
                CreateDestructableLoc(0x42303051, udg_D_PointOffset, 180.00, 1.80, 0)
            endif
        else
            if udg_RandomNumber == 2 then
                CreateDestructableLoc(0x4230304C, udg_D_PointOffset, 270.00, 2.30, 0)
            else
                if udg_RandomNumber == 3 then
                    CreateDestructableLoc(0x4230304D, udg_D_PointOffset, 270.00, 2.70, 0)
                    if GetRandomInt(1, 2) == 1 then
                        CreateDestructableLoc(0x4230304F, udg_D_PointOffset, GetRandomReal(0, 360.00), 1.30, 0)
                    else
                        CreateDestructableLoc(0x4230304E, udg_D_PointOffset, GetRandomReal(0, 360.00), 1.00, 0)
                    endif
                else
                    if udg_RandomNumber == 4 then
                        CreateDestructableLoc(0x4230304B, udg_D_PointOffset, 180.00, 2.40, 0)
                    else
                        if udg_RandomNumber == 5 then
                            CreateDestructableLoc(0x42303052, udg_D_PointOffset, 270.00, 2.40, 0)
                        else
                            if GetBooleanOr(udg_RandomNumber == 6, udg_RandomNumber == 7) then
                                udg_Point = OffsetLocation(udg_D_PointOffset, -30.00, 0.00)
                                CreateDestructableLoc(0x42303053, udg_Point, 180.00, 0.90, 0)
                                RemoveLocation(udg_Point)
                            else
                                if udg_RandomNumber == 8 then
                                    CreateDestructableLoc(0x42303135, udg_D_PointOffset, 270.00, 1.50, 0)
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
    if udg_D_WallType == 4 then
        if udg_RandomNumber == 1 then
            if not (udg_D_Torches == 5) then
                udg_D_Torches = udg_D_Torches + 1
                CreateDestructableLoc(0x42303051, udg_D_PointOffset, 90.00, 1.80, 0)
            endif
        else
            if udg_RandomNumber == 2 then
                CreateDestructableLoc(0x4230304C, udg_D_PointOffset, 190.00, 2.30, 0)
            else
                if udg_RandomNumber == 3 then
                    CreateDestructableLoc(0x4230304D, udg_D_PointOffset, 180.00, 2.70, 0)
                    if GetRandomInt(1, 2) == 1 then
                        CreateDestructableLoc(0x4230304F, udg_D_PointOffset, GetRandomReal(0, 360.00), 1.30, 0)
                    else
                        CreateDestructableLoc(0x4230304E, udg_D_PointOffset, GetRandomReal(0, 360.00), 1.00, 0)
                    endif
                else
                    if udg_RandomNumber == 4 then
                        CreateDestructableLoc(0x4230304B, udg_D_PointOffset, 90.00, 2.40, 0)
                    else
                        if udg_RandomNumber == 5 then
                            CreateDestructableLoc(0x42303052, udg_D_PointOffset, 0.00, 2.40, 0)
                        else
                            if GetBooleanOr(udg_RandomNumber == 6, udg_RandomNumber == 7) then
                                udg_Point = OffsetLocation(udg_D_PointOffset, 0.00, 30.00)
                                CreateDestructableLoc(0x42303053, udg_Point, 90.00, 0.90, 0)
                                RemoveLocation(udg_Point)
                            else
                                if udg_RandomNumber == 8 then
                                    CreateDestructableLoc(0x42303135, udg_D_PointOffset, 180.00, 1.50, 0)
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
    RemoveLocation(udg_D_PointOffset)
endfunction

function InitTrig_Gen_Decor_Walls
    gg_trg_Gen_Decor_Walls = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Decor_Walls, function Trig_Gen_Decor_Walls_Actions)
endfunction
