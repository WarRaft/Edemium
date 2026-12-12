trigger gg_trg_Gen_Creeps_Skills = null

function Trig_Gen_Creeps_Skills_Func002A
    UnitAddAbility(GetEnumUnit(), 0x4177616E)
    if udg_Difficulty != 1 then
        if GetUnitTypeId(GetEnumUnit()) == 0x6E303032 or GetUnitTypeId(GetEnumUnit()) == 0x6E303030 or GetUnitTypeId(GetEnumUnit()) == 0x6E303034 or GetUnitTypeId(GetEnumUnit()) == 0x6E30304B then
            UnitAddAbility(GetEnumUnit(), 0x41303232)
        else
            if GetUnitTypeId(GetEnumUnit()) == 0x6E303033 or GetUnitTypeId(GetEnumUnit()) == 0x6E303035 or GetUnitTypeId(GetEnumUnit()) == 0x6E30304A or GetUnitTypeId(GetEnumUnit()) == 0x6E30304E or GetUnitTypeId(GetEnumUnit()) == 0x6E303041 then
                UnitAddAbility(GetEnumUnit(), 0x41303139)
            else
                if GetUnitTypeId(GetEnumUnit()) == 0x6E303043 then
                    UnitAddAbility(GetEnumUnit(), 0x41303456)
                else
                    if GetUnitTypeId(GetEnumUnit()) == 0x6E30304F then
                        UnitAddAbility(GetEnumUnit(), 0x41303541)
                    else
                        if GetUnitTypeId(GetEnumUnit()) == 0x6E303050 then
                            UnitAddAbility(GetEnumUnit(), 0x41303544)
                        else
                            if GetUnitTypeId(GetEnumUnit()) == 0x6E303051 then
                                UnitAddAbility(GetEnumUnit(), 0x4130354C)
                            else
                                if GetUnitTypeId(GetEnumUnit()) == 0x6E303052 then
                                    UnitAddAbility(GetEnumUnit(), 0x41303232)
                                    UnitAddAbility(GetEnumUnit(), 0x4130354A)
                                else
                                    if GetUnitTypeId(GetEnumUnit()) == 0x6E303054 then
                                        UnitAddAbility(GetEnumUnit(), 0x41303546)
                                        UnitAddAbility(GetEnumUnit(), 0x41303551)
                                    else
                                        if GetUnitTypeId(GetEnumUnit()) == 0x6E303055 then
                                            UnitAddAbility(GetEnumUnit(), 0x4130354A)
                                        endif
                                    endif
                                endif
                            endif
                        endif
                    endif
                endif
            endif
        endif
    endif
endfunction

function Trig_Gen_Creeps_Skills_Actions
    udg_UnitGroup = GetUnitsOfPlayerMatching(Player(11), null)
    ForGroupBJ(udg_UnitGroup, function Trig_Gen_Creeps_Skills_Func002A)
    DestroyGroup(udg_UnitGroup)
endfunction

function InitTrig_Gen_Creeps_Skills
    gg_trg_Gen_Creeps_Skills = CreateTrigger()
    TriggerAddAction(gg_trg_Gen_Creeps_Skills, function Trig_Gen_Creeps_Skills_Actions)
endfunction
