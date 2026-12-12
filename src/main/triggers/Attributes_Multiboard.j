trigger gg_trg_Attributes_Multiboard = null

function Trig_Attributes_Multiboard_Actions
    CreateMultiboardBJ(1, 3, "TRIGSTR_6348")
    udg_AttributesBoard = GetLastCreatedMultiboard()
    MultiboardSetItemIconBJ(udg_AttributesBoard, 1, 1, "ReplaceableTextures\\CommandButtons\\BTNArcturus.blp")
    MultiboardSetItemIconBJ(udg_AttributesBoard, 1, 2, "ReplaceableTextures\\CommandButtons\\PASSkill20.blp")
    MultiboardSetItemIconBJ(udg_AttributesBoard, 1, 3, "ReplaceableTextures\\CommandButtons\\PASSkill4.blp")
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = 3
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        MultiboardSetItemWidthBJ(udg_AttributesBoard, 1, GetForLoopIndexA(), 12.00)
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 1, "Очки навыков: " + I2S(udg_AS_Points))
    MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 2, "Шанс блока: " + (I2S(R2I(udg_ChanceBlock)) + "%"))
    MultiboardSetItemValueBJ(udg_AttributesBoard, 1, 3, "Шанс разгрома: " + (I2S(R2I(udg_ChanceCrit)) + "%"))
endfunction

function InitTrig_Attributes_Multiboard
    gg_trg_Attributes_Multiboard = CreateTrigger()
    TriggerRegisterTimerEventSingle(gg_trg_Attributes_Multiboard, 3.00)
    TriggerAddAction(gg_trg_Attributes_Multiboard, function Trig_Attributes_Multiboard_Actions)
endfunction
