group array udg_Temp_Group

function GroupToGroupUnitMoving
    GroupAddUnit(udg_Temp_Group[1], GetEnumUnit())
endfunction

function GroupToGroup takes group gold, group gnew
    udg_Temp_Group[1] = gnew
    ForGroup(gold, function GroupToGroupUnitMoving)
    udg_Temp_Group[1] = null
endfunction
