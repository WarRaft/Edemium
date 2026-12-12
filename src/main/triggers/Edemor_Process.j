trigger gg_trg_Edemor_Process = null

function Trig_Edemor_Process_Actions
    RemoveItemFromStockBJ(0x49303158, GetTriggerUnit())
    RemoveItemFromStockBJ(0x49303159, GetTriggerUnit())
    RemoveItemFromStockBJ(0x4930315A, GetTriggerUnit())
    RemoveItemFromStockBJ(0x49303230, GetTriggerUnit())
    RemoveItemFromStockBJ(0x49303231, GetTriggerUnit())
    AddItemToStockBJ(0x49303158, GetTriggerUnit(), 0, 1)
    AddItemToStockBJ(0x49303159, GetTriggerUnit(), 0, 1)
    AddItemToStockBJ(0x4930315A, GetTriggerUnit(), 0, 1)
    AddItemToStockBJ(0x49303230, GetTriggerUnit(), 0, 1)
    AddItemToStockBJ(0x49303231, GetTriggerUnit(), 0, 1)
    if GetItemTypeId(GetSoldItem()) == 0x49303158 and udg_ER_Count < 10 + 2 * udg_TierUnlocked then
        udg_ER_Creeps[1] = udg_ER_Creeps[1] + 1
        udg_ER_Reward = udg_ER_Reward + 4
        udg_ER_Count = udg_ER_Count + 1
    else
        if GetItemTypeId(GetSoldItem()) == 0x49303159 and udg_ER_Count < 10 + 2 * udg_TierUnlocked then
            udg_ER_Creeps[2] = udg_ER_Creeps[2] + 1
            udg_ER_Reward = udg_ER_Reward + 6
            udg_ER_Count = udg_ER_Count + 1
        else
            if GetItemTypeId(GetSoldItem()) == 0x4930315A and udg_ER_Count < 10 + 2 * udg_TierUnlocked then
                udg_ER_Creeps[3] = udg_ER_Creeps[3] + 1
                udg_ER_Reward = udg_ER_Reward + 8
                udg_ER_Count = udg_ER_Count + 1
            else
                if GetItemTypeId(GetSoldItem()) == 0x49303230 and udg_ER_Count < 10 + 2 * udg_TierUnlocked then
                    udg_ER_Creeps[4] = udg_ER_Creeps[4] + 1
                    udg_ER_Reward = udg_ER_Reward + 10
                    udg_ER_Count = udg_ER_Count + 1
                endif
            endif
        endif
    endif
    ClearTextMessagesBJ(GetPlayersAll())
    DisplayTimedTextToForce(GetPlayersAll(), 600.00, "Слабых монстров: " + I2S(udg_ER_Creeps[1]))
    DisplayTimedTextToForce(GetPlayersAll(), 600.00, "Обычных монстров: " + I2S(udg_ER_Creeps[2]))
    DisplayTimedTextToForce(GetPlayersAll(), 600.00, "Сильных монстров: " + I2S(udg_ER_Creeps[3]))
    DisplayTimedTextToForce(GetPlayersAll(), 600.00, "Ужасных монстров: " + I2S(udg_ER_Creeps[4]))
    if GetItemTypeId(GetSoldItem()) == 0x49303231 then
        RemoveItemFromStockBJ(0x49303158, GetTriggerUnit())
        RemoveItemFromStockBJ(0x49303159, GetTriggerUnit())
        RemoveItemFromStockBJ(0x4930315A, GetTriggerUnit())
        RemoveItemFromStockBJ(0x49303230, GetTriggerUnit())
        RemoveItemFromStockBJ(0x49303231, GetTriggerUnit())
        EnableTrigger(gg_trg_Creep_Kill)
        EnableTrigger(gg_trg_Edemor_Check)
        ClearTextMessagesBJ(GetPlayersAll())
        EnableTrigger(gg_trg_Edemor_Transparent)
        SetUnitAnimation(gg_unit_h00V_0063, "death")
        EnableTrigger(gg_trg_Edemium_Hero_Dies)
        EnableTrigger(gg_trg_Edemor_Periodic)
    endif
    RemoveItem(GetSoldItem())
endfunction

function InitTrig_Edemor_Process
    gg_trg_Edemor_Process = CreateTrigger()
    TriggerRegisterUnitEvent(gg_trg_Edemor_Process, gg_unit_h00V_0063, EVENT_UNIT_SELL_ITEM)
    TriggerAddAction(gg_trg_Edemor_Process, function Trig_Edemor_Process_Actions)
endfunction
