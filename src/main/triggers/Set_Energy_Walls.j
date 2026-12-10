integer array udg_EnergyWallCount
trigger gg_trg_Set_Energy_Walls = null

function Trig_Set_Energy_Walls_Func003A
    udg_EnergyWallX[udg_Temp_Integer[1]] = R2I(GetUnitX(GetEnumUnit()))
    udg_EnergyWallY[udg_Temp_Integer[1]] = R2I(GetUnitY(GetEnumUnit()))
    udg_EnergyWallAngle[udg_Temp_Integer[1]] = R2I(GetUnitFacing(GetEnumUnit()))
    RemoveUnit(GetEnumUnit())
    udg_Temp_Integer[1] = udg_Temp_Integer[1] + 1
endfunction

function Trig_Set_Energy_Walls_Actions
    udg_Temp_Integer[1] = 1
    udg_EnergyWallCount[1] = $B
    ForGroupBJ(GetUnitsOfPlayerAndTypeId(Player($F), 'h00I'), function Trig_Set_Energy_Walls_Func003A)
endfunction

function InitTrig_Set_Energy_Walls
    gg_trg_Set_Energy_Walls = CreateTrigger()
    TriggerRegisterTimerEventSingle(gg_trg_Set_Energy_Walls, 5.)
    TriggerAddAction(gg_trg_Set_Energy_Walls, function Trig_Set_Energy_Walls_Actions)
endfunction
