trigger gg_trg_Creep_Kill_Recipes = null

function Trig_Creep_Kill_Recipes_Actions
    if GetRandomInt(1, 100) <= 2 then
        udg_Point = GetUnitLoc(GetDyingUnit())
        if GetUnitTypeId(GetDyingUnit()) == 0x6E303032 or GetUnitTypeId(GetDyingUnit()) == 0x6E303033 and not udg_CC_SecretUnlocked[1] then
            CreateItemLoc(0x49303137, udg_Point)
        else
            if GetUnitTypeId(GetDyingUnit()) == 0x6E30304A and not udg_CC_SecretUnlocked[2] then
                CreateItemLoc(0x49303132, udg_Point)
            else
                if GetUnitTypeId(GetDyingUnit()) == 0x6E303031 or GetUnitTypeId(GetDyingUnit()) == 0x6E303030 and not udg_CC_SecretUnlocked[3] then
                    CreateItemLoc(0x49303134, udg_Point)
                else
                    if GetUnitTypeId(GetDyingUnit()) == 0x6E303035 or GetUnitTypeId(GetDyingUnit()) == 0x6E303034 and not udg_CC_SecretUnlocked[4] then
                        CreateItemLoc(0x49303136, udg_Point)
                    else
                        if GetUnitTypeId(GetDyingUnit()) == 0x6E30304E and not udg_CC_SecretUnlocked[6] then
                            CreateItemLoc(0x49303037, udg_Point)
                        else
                            if GetUnitTypeId(GetDyingUnit()) == 0x6E303043 and not udg_CC_SecretUnlocked[7] then
                                CreateItemLoc(0x49303038, udg_Point)
                            else
                                if GetUnitTypeId(GetDyingUnit()) == 0x6E30304B and not udg_CC_SecretUnlocked[8] then
                                    CreateItemLoc(0x49303039, udg_Point)
                                else
                                    if GetUnitTypeId(GetDyingUnit()) == 0x6E303055 and not udg_CC_SecretUnlocked[9] then
                                        CreateItemLoc(0x49303041, udg_Point)
                                    else
                                        if GetUnitTypeId(GetDyingUnit()) == 0x6E303051 and not udg_CC_SecretUnlocked[10] then
                                            CreateItemLoc(0x49303042, udg_Point)
                                        else
                                            if GetUnitTypeId(GetDyingUnit()) == 0x6E303041 and not udg_CC_SecretUnlocked[11] then
                                                CreateItemLoc(0x49303043, udg_Point)
                                            else
                                                if GetUnitTypeId(GetDyingUnit()) == 0x6E303052 and not udg_CC_SecretUnlocked[12] then
                                                    CreateItemLoc(0x49303044, udg_Point)
                                                else
                                                    if GetUnitTypeId(GetDyingUnit()) == 0x6E30304F and not udg_CC_SecretUnlocked[14] then
                                                        CreateItemLoc(0x49303048, udg_Point)
                                                    else
                                                        if GetUnitTypeId(GetDyingUnit()) == 0x6E30305A and not udg_CC_SecretUnlocked[15] then
                                                            CreateItemLoc(0x49303049, udg_Point)
                                                        else
                                                            if GetUnitTypeId(GetDyingUnit()) == 0x6E303050 and not udg_CC_SecretUnlocked[16] then
                                                                CreateItemLoc(0x4930304A, udg_Point)
                                                            else
                                                                if GetUnitTypeId(GetDyingUnit()) == 0x6E303056 and not udg_CC_SecretUnlocked[18] then
                                                                    CreateItemLoc(0x4930304E, udg_Point)
                                                                else
                                                                    if GetUnitTypeId(GetDyingUnit()) == 0x6E303054 and not udg_CC_SecretUnlocked[19] then
                                                                        CreateItemLoc(0x4930304F, udg_Point)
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
                            endif
                        endif
                    endif
                endif
            endif
        endif
        RemoveLocation(udg_Point)
    endif
endfunction

function InitTrig_Creep_Kill_Recipes
    gg_trg_Creep_Kill_Recipes = CreateTrigger()
    TriggerAddAction(gg_trg_Creep_Kill_Recipes, function Trig_Creep_Kill_Recipes_Actions)
endfunction
