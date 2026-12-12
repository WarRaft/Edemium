trigger gg_trg_Decorations_Click = null

function Trig_Decorations_Click_Conditions returns boolean
    return GetDestructableTypeId(GetOrderTargetDestructable()) == 0x42303053 or GetDestructableTypeId(GetOrderTargetDestructable()) == 0x42303156 or GetDestructableTypeId(GetOrderTargetDestructable()) == 0x4230314B or GetDestructableTypeId(GetOrderTargetDestructable()) == 0x4230314C or GetDestructableTypeId(GetOrderTargetDestructable()) == 0x4230315A or GetDestructableTypeId(GetOrderTargetDestructable()) == 0x42303159 or GetDestructableTypeId(GetOrderTargetDestructable()) == 0x42303231
endfunction

function Trig_Decorations_Click_Actions
    udg_D_Point1 = GetUnitLoc(GetTriggerUnit())
    udg_D_Point2 = GetDestructableLoc(GetOrderTargetDestructable())
    if GetDestructableTypeId(GetOrderTargetDestructable()) == 0x42303053 or GetDestructableTypeId(GetOrderTargetDestructable()) == 0x42303156 then
        if DistanceBetweenPoints(udg_D_Point1, udg_D_Point2) < 300.00 then
            KillDestructable(GetOrderTargetDestructable())
            if GetDestructableTypeId(GetOrderTargetDestructable()) == 0x42303053 then
                udg_RandomNumber = GetRandomInt(2, 4)
                udg_LightOrbs[1] = udg_LightOrbs[1] + udg_RandomNumber
                udg_LightIterations = udg_LightIterations + udg_RandomNumber
                EnableTrigger(gg_trg_Orbs_Spawn)
            else
                if GetRandomInt(1, 10) <= 8 then
                    CreateItemLoc(udg_CC_IngredientItem[GetRandomInt(1, udg_CC_IngredientDrop)], udg_D_Point2)
                endif
            endif
            if GetRandomInt(1, 20) == 20 then
                CreateNUnitsAtLoc(1, udg_D_CreepType[GetRandomInt(1, 3)], Player(11), udg_D_Point2, GetRandomReal(0, 360.00))
            endif
        else
            IssuePointOrderLocBJ(udg_Arct, "move", udg_D_Point2)
            CreateTextTagUnitBJ("TRIGSTR_5370", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
            SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
            SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
            SetTextTagLifespanBJ(GetLastCreatedTextTag(), 2.00)
            SetTextTagFadepointBJ(GetLastCreatedTextTag(), 1.50)
        endif
    else
        if DistanceBetweenPoints(udg_D_Point1, udg_D_Point2) < 300.00 then
            ModifyGateBJ(bj_GATEOPERATION_OPEN, GetOrderTargetDestructable())
            if GetDestructableTypeId(GetOrderTargetDestructable()) == 0x4230315A or GetDestructableTypeId(GetOrderTargetDestructable()) == 0x42303159 then
                CreateTextTagUnitBJ("TRIGSTR_5514", udg_Arct, 0, 11.00, 100.00, 100.00, 100.00, 0)
                SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
                SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
                SetTextTagLifespanBJ(GetLastCreatedTextTag(), 1.50)
                SetTextTagFadepointBJ(GetLastCreatedTextTag(), 1.30)
                udg_Point = GetDestructableLoc(GetOrderTargetDestructable())
                CreateNUnitsAtLoc(1, 0x68303039, Player(11), udg_Point, bj_UNIT_FACING)
                RemoveLocation(udg_Point)
                UnitAddAbilityBJ(0x4130344C, GetLastCreatedUnit())
                UnitApplyTimedLifeBJ(2.50, 0x42544C46, GetLastCreatedUnit())
                IssueImmediateOrderBJ(GetLastCreatedUnit(), "stomp")
            else
                if GetDestructableTypeId(GetOrderTargetDestructable()) == 0x42303231 then
                    udg_Point = GetUnitLoc(udg_Arct)
                    udg_RandomNumber = GetRandomInt(1, 3)
                    if udg_RandomNumber == 1 then
                        CreateItemLoc(0x49303131, udg_Point)
                    else
                        if udg_RandomNumber == 2 then
                            CreateItemLoc(0x49303055, udg_Point)
                        else
                            CreateItemLoc(0x49303143, udg_Point)
                        endif
                    endif
                    PlaySoundAtPointBJ(gg_snd_FrogWhat1, 100.00, udg_Point, 150.00)
                    RemoveLocation(udg_Point)
                endif
            endif
        else
            IssuePointOrderLocBJ(udg_Arct, "move", udg_D_Point2)
            if GetRandomInt(1, 2) == 1 then
                CreateTextTagUnitBJ("TRIGSTR_6500", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
            else
                CreateTextTagUnitBJ("TRIGSTR_6502", udg_Arct, 0, 10.00, 100.00, 100.00, 100.00, 0)
            endif
            SetTextTagVelocityBJ(GetLastCreatedTextTag(), 45.00, 90.00)
            SetTextTagPermanentBJ(GetLastCreatedTextTag(), false)
            SetTextTagLifespanBJ(GetLastCreatedTextTag(), 2.00)
            SetTextTagFadepointBJ(GetLastCreatedTextTag(), 1.50)
        endif
    endif
    RemoveLocation(udg_D_Point1)
    RemoveLocation(udg_D_Point2)
endfunction

function InitTrig_Decorations_Click
    gg_trg_Decorations_Click = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Decorations_Click, gg_unit_H000_0004, EVENT_UNIT_ISSUED_TARGET_ORDER)
    TriggerAddCondition(gg_trg_Decorations_Click, Condition(function Trig_Decorations_Click_Conditions))
    TriggerAddAction(gg_trg_Decorations_Click, function Trig_Decorations_Click_Actions)
endfunction
