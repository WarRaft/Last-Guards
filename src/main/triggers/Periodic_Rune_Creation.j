trigger gg_trg_Periodic_Rune_Creation = null

function Trig_Periodic_Rune_Creation_Actions
    if CountPlayersInForceBJ(udg_IGRAET) >= 3 then
        udg_Temp_Integer[4] = 3
    else
        if CountPlayersInForceBJ(udg_IGRAET) >= 2 then
            udg_Temp_Integer[4] = 2
        else
            if CountPlayersInForceBJ(udg_IGRAET) >= 1 then
                udg_Temp_Integer[4] = 1
            endif
        endif
    endif
    if udg_Is_Rune_On_Position[bj_forLoopAIndex] == false then
        udg_Temp_Integer[3] = 4
        bj_forLoopAIndex = 1
        bj_forLoopAIndexEnd = udg_Temp_Integer[4]
        loop
            exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
            if udg_Is_Rune_On_Position[bj_forLoopAIndex] == false then
                udg_Temp_Integer[2] = GetRandomInt(1, udg_Temp_Integer[3])
                if udg_Temp_Integer[2] == 1 then
                    CreateItemLoc('I013', Location(I2R(udg_Rune_Position_X[bj_forLoopAIndex]), I2R(udg_Rune_Position_Y[bj_forLoopAIndex])))
                endif
                if udg_Temp_Integer[2] == 2 then
                    CreateItemLoc('I014', Location(I2R(udg_Rune_Position_X[bj_forLoopAIndex]), I2R(udg_Rune_Position_Y[bj_forLoopAIndex])))
                endif
                if udg_Temp_Integer[2] == 3 then
                    CreateItemLoc('I016', Location(I2R(udg_Rune_Position_X[bj_forLoopAIndex]), I2R(udg_Rune_Position_Y[bj_forLoopAIndex])))
                endif
                if udg_Temp_Integer[2] == 4 then
                    CreateItemLoc('I017', Location(I2R(udg_Rune_Position_X[bj_forLoopAIndex]), I2R(udg_Rune_Position_Y[bj_forLoopAIndex])))
                endif
                AddSpecialEffectLocBJ(Location(I2R(udg_Rune_Position_X[bj_forLoopAIndex]), I2R(udg_Rune_Position_Y[bj_forLoopAIndex])), "Effects\\ShadowAssault.mdx")
                DestroyEffectWithWait(bj_lastCreatedEffect, 3.)
                udg_Is_Rune_On_Position[bj_forLoopAIndex] = true
            endif
            bj_forLoopAIndex = bj_forLoopAIndex + 1
        endloop
    endif
endfunction

function InitTrig_Periodic_Rune_Creation
    gg_trg_Periodic_Rune_Creation = CreateTrigger()
    DisableTrigger(gg_trg_Periodic_Rune_Creation)
    TriggerRegisterTimerEventPeriodic(gg_trg_Periodic_Rune_Creation, 60.1)
    TriggerAddAction(gg_trg_Periodic_Rune_Creation, function Trig_Periodic_Rune_Creation_Actions)
endfunction
