trigger gg_trg_Map_Generate = null

function Trig_Map_Generate_Func014Func002Func001A
    udg_Point = GetDestructableLoc(GetEnumDestructable())
    CreateDestructableLoc(0x42303146, udg_Point, 270.00, 12.00, 0)
    RemoveLocation(udg_Point)
    if GetDestructableTypeId(GetEnumDestructable()) == 0x42303136 then
        RemoveDestructable(GetEnumDestructable())
    endif
endfunction


function Trig_Map_Generate_Func014Func002Func003Func003A
    SetUnitUserData(GetEnumUnit(), 7)
endfunction

function Trig_Map_Generate_Func014Func002Func003Func010A
    SetUnitUserData(GetEnumUnit(), 1)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_UnitGroup)
endfunction

function Trig_Map_Generate_Func014Func002Func003Func012A
    SetUnitUserData(GetEnumUnit(), 2)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_UnitGroup)
endfunction

function Trig_Map_Generate_Func014Func002Func003Func014A
    SetUnitUserData(GetEnumUnit(), 3)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_UnitGroup)
endfunction

function Trig_Map_Generate_Func014Func002Func003Func016A
    SetUnitUserData(GetEnumUnit(), 4)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_UnitGroup)
endfunction

function Trig_Map_Generate_Func014Func002Func003Func018A
    SetUnitUserData(GetEnumUnit(), 71)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_UnitGroup)
endfunction

function Trig_Map_Generate_Func014Func002Func003Func020A
    SetUnitUserData(GetEnumUnit(), 72)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_UnitGroup)
endfunction

function Trig_Map_Generate_Func014Func002Func003Func022A
    SetUnitUserData(GetEnumUnit(), 74)
    GroupRemoveUnitSimple(GetEnumUnit(), udg_UnitGroup)
endfunction















function Trig_Map_Generate_Actions
    if udg_EM_Generate == 1 then
        udg_UnitGroup = GetUnitsInRectMatching(gg_rct_Tier_1, null)
        GroupRemoveUnitSimple(gg_unit_h00K_0105, udg_UnitGroup)
        GroupRemoveUnitSimple(gg_unit_h00K_0095, udg_UnitGroup)
        SetUnitUserData(gg_unit_h00K_0105, 6)
        SetUnitUserData(gg_unit_h00K_0095, 7)
        ForGroupBJ(udg_UnitGroup, function Trig_Map_Generate_Func014Func002Func003Func003A)
        ForGroupBJ(GetRandomSubGroup(1, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func003Func010A)
        ForGroupBJ(GetRandomSubGroup(1, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func003Func014A)
        ForGroupBJ(GetRandomSubGroup(1, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func003Func016A)
        ForGroupBJ(GetRandomSubGroup(2, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func003Func018A)
        ForGroupBJ(GetRandomSubGroup(2, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func003Func020A)
        DestroyGroup(udg_UnitGroup)
    else
        if udg_EM_Generate == 2 then
            EnumDestructablesInRect(gg_rct_Tier_2, null, function Trig_Map_Generate_Func014Func002Func001A)
            udg_UnitGroup = GetUnitsInRectMatching(gg_rct_Tier_2, null)
            GroupRemoveUnitSimple(gg_unit_h00K_0123, udg_UnitGroup)
            SetUnitUserData(gg_unit_h00K_0123, 6)
            ForGroupBJ(udg_UnitGroup, function Trig_Map_Generate_Func014Func002Func003Func003A)
            ForGroupBJ(GetRandomSubGroup(1, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func003Func010A)
            ForGroupBJ(GetRandomSubGroup(1, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func003Func012A)
            ForGroupBJ(GetRandomSubGroup(1, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func003Func014A)
            ForGroupBJ(GetRandomSubGroup(1, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func003Func016A)
            ForGroupBJ(GetRandomSubGroup(3, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func003Func018A)
            ForGroupBJ(GetRandomSubGroup(2, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func003Func020A)
            ForGroupBJ(GetRandomSubGroup(2, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func003Func022A)
            DestroyGroup(udg_UnitGroup)
        else
            if udg_EM_Generate == 3 then
                EnumDestructablesInRect(gg_rct_Tier_3, null, function Trig_Map_Generate_Func014Func002Func001A)
                udg_UnitGroup = GetUnitsInRectMatching(gg_rct_Tier_3, null)
                ForGroupBJ(udg_UnitGroup, function Trig_Map_Generate_Func014Func002Func003Func003A)
                GroupRemoveUnitSimple(gg_unit_h00K_0142, udg_UnitGroup)
                GroupRemoveUnitSimple(gg_unit_h00K_0100, udg_UnitGroup)
                GroupRemoveUnitSimple(gg_unit_h00K_0155, udg_UnitGroup)
                GroupRemoveUnitSimple(gg_unit_h00K_0153, udg_UnitGroup)
                SetUnitUserData(gg_unit_h00K_0142, 6)
                ForGroupBJ(GetRandomSubGroup(1, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func003Func010A)
                ForGroupBJ(GetRandomSubGroup(1, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func003Func012A)
                ForGroupBJ(GetRandomSubGroup(1, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func003Func014A)
                ForGroupBJ(GetRandomSubGroup(1, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func003Func016A)
                ForGroupBJ(GetRandomSubGroup(3, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func003Func018A)
                ForGroupBJ(GetRandomSubGroup(2, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func003Func020A)
                ForGroupBJ(GetRandomSubGroup(3, udg_UnitGroup), function Trig_Map_Generate_Func014Func002Func003Func022A)
                SetUnitUserData(gg_unit_h00K_0100, 73)
                SetUnitUserData(gg_unit_h00K_0155, 73)
                SetUnitUserData(gg_unit_h00K_0153, 73)
                DestroyGroup(udg_UnitGroup)
            endif
        endif
    endif
endfunction

function InitTrig_Map_Generate
    gg_trg_Map_Generate = CreateTrigger()
    TriggerAddAction(gg_trg_Map_Generate, function Trig_Map_Generate_Actions)
endfunction
