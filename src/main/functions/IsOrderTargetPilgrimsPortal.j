function IsOrderTargetPilgrimsPortal returns boolean
    return GetUnitTypeId(GetOrderTargetUnit()) == 0x6E303048
endfunction
