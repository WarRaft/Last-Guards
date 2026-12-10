real array udg_Rune_On_Base_Dummy_X
real array udg_Rune_On_Base_Dummy_Y
string array udg_Rune_On_Base_Effect_String
trigger gg_trg_Messager = null

function Trig_Messager_Actions
    ConditionalTriggerExecute(gg_trg_Start_game)
    CreateNUnitsAtLoc(1, 'h009', Player($B), GetRectCenter(gg_rct_Portal_Attack_Dummy_Left), bj_UNIT_FACING)
    udg_Dammy_Portal[1] = bj_lastCreatedUnit
    SetUnitFlyHeight(udg_Dammy_Portal[1], 150., 1200.)
    CreateNUnitsAtLoc(1, 'h009', Player($B), GetRectCenter(gg_rct_Portal_Attack_Dummy_Right), bj_UNIT_FACING)
    udg_Dammy_Portal[2] = bj_lastCreatedUnit
    SetUnitFlyHeight(udg_Dammy_Portal[2], 150., 1200.)
    CreateNUnitsAtLoc(1, 'h009', Player($B), GetRectCenter(gg_rct_Portal_Attack_Dummy_Top), bj_UNIT_FACING)
    udg_Dammy_Portal[3] = bj_lastCreatedUnit
    SetUnitFlyHeight(udg_Dammy_Portal[3], 150., 1200.)
    udg_Rune_On_Base_Dummy_X[1] = 1220.
    udg_Rune_On_Base_Dummy_Y[1] = -4740.
    udg_Rune_On_Base_Effect_String[1] = "Doodads\\Cinematic\\GlowingRunes\\GlowingRunes0.mdl"
    udg_Rune_On_Base_Dummy_X[2] = 1745.
    udg_Rune_On_Base_Dummy_Y[2] = -6380.
    udg_Rune_On_Base_Effect_String[2] = "Doodads\\Cinematic\\GlowingRunes\\GlowingRunes1.mdl"
    udg_Rune_On_Base_Dummy_X[3] = 1100.
    udg_Rune_On_Base_Dummy_Y[3] = -5000.
    udg_Rune_On_Base_Effect_String[3] = "Doodads\\Cinematic\\GlowingRunes\\GlowingRunes2.mdl"
    udg_Rune_On_Base_Dummy_X[4] = 1735.
    udg_Rune_On_Base_Dummy_Y[4] = -6160.
    udg_Rune_On_Base_Effect_String[4] = "Doodads\\Cinematic\\GlowingRunes\\GlowingRunes3.mdl"
    udg_Rune_On_Base_Dummy_X[5] = 1400.
    udg_Rune_On_Base_Dummy_Y[5] = -4990.
    udg_Rune_On_Base_Effect_String[5] = "Doodads\\Cinematic\\GlowingRunes\\GlowingRunes4.mdl"
    udg_Rune_On_Base_Dummy_X[6] = 1600.
    udg_Rune_On_Base_Dummy_Y[6] = -6310.
    udg_Rune_On_Base_Effect_String[6] = "Doodads\\Cinematic\\GlowingRunes\\GlowingRunes5.mdl"
    udg_Rune_On_Base_Dummy_X[7] = 800.
    udg_Rune_On_Base_Dummy_Y[7] = -6420.
    udg_Rune_On_Base_Effect_String[7] = "Doodads\\Cinematic\\GlowingRunes\\GlowingRunes6.mdl"
    udg_Rune_On_Base_Dummy_X[8] = 800.
    udg_Rune_On_Base_Dummy_Y[8] = -6200.
    udg_Rune_On_Base_Effect_String[8] = "Doodads\\Cinematic\\GlowingRunes\\GlowingRunes7.mdl"
    udg_Rune_On_Base_Dummy_X[9] = 1000.
    udg_Rune_On_Base_Dummy_Y[9] = -6400.
    udg_Rune_On_Base_Effect_String[9] = "Doodads\\Cinematic\\GlowingRunes\\GlowingRunes8.mdl"
    udg_Rune_Position_X[1] = $58C
    udg_Rune_Position_Y[1] = -$AF0
    udg_Rune_Position_X[2] = $BE5
    udg_Rune_Position_Y[2] = -7523
    udg_Rune_Position_X[3] = -390
    udg_Rune_Position_Y[3] = -8275
    udg_Arrow_Pointer_Guide_X[1] = $4CE
    udg_Arrow_Pointer_Guide_Y[1] = -5065
    udg_Arrow_Pointer_Guide_Angle[1] = $B4
    udg_Arrow_Pointer_Guide_X[2] = $62C
    udg_Arrow_Pointer_Guide_Y[2] = -6220
    udg_Arrow_Pointer_Guide_Angle[2] = 45
    udg_Arrow_Pointer_Guide_X[3] = $53A
    udg_Arrow_Pointer_Guide_Y[3] = -5220
    udg_Arrow_Pointer_Guide_Angle[3] = $B4
    udg_Arrow_Pointer_Guide_X[4] = $65C
    udg_Arrow_Pointer_Guide_Y[4] = -6130
    udg_Arrow_Pointer_Guide_Angle[4] = 45
    udg_Arrow_Pointer_Guide_X[5] = $461
    udg_Arrow_Pointer_Guide_Y[5] = -5223
    udg_Arrow_Pointer_Guide_Angle[5] = $B4
    udg_Arrow_Pointer_Guide_X[6] = $591
    udg_Arrow_Pointer_Guide_Y[6] = -6215
    udg_Arrow_Pointer_Guide_Angle[6] = 45
    udg_Arrow_Pointer_Guide_X[7] = 822
    udg_Arrow_Pointer_Guide_Y[7] = -6227
    udg_Arrow_Pointer_Guide_Angle[7] = 315
    udg_Arrow_Pointer_Guide_X[8] = $40C
    udg_Arrow_Pointer_Guide_Y[8] = -6216
    udg_Arrow_Pointer_Guide_Angle[8] = 315
    udg_Arrow_Pointer_Guide_X[9] = 790
    udg_Arrow_Pointer_Guide_Y[9] = -6050
    udg_Arrow_Pointer_Guide_Angle[9] = 315
    udg_Arrow_Pointer_Guide_Count = CountPlayersInForceBJ(udg_IGRAET)
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = CountPlayersInForceBJ(udg_IGRAET)
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        CreateNUnitsAtLoc(1, 'h00U', Player($F), Location(I2R(udg_Arrow_Pointer_Guide_X[bj_forLoopAIndex]), I2R(udg_Arrow_Pointer_Guide_Y[bj_forLoopAIndex])), I2R(udg_Arrow_Pointer_Guide_Angle[bj_forLoopAIndex]))
        udg_Arrow_Pointer_Guide_Unit[bj_forLoopAIndex] = bj_lastCreatedUnit
        AddSpecialEffectTargetUnitBJ("origin", bj_lastCreatedUnit, "Effects\\Arrow - Chapter Browse - Rotated.mdx")
        udg_Arrow_Pointer_Guide_Effect[bj_forLoopAIndex] = bj_lastCreatedEffect
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
    AddSpecialEffectLocBJ(Location(I2R(udg_Rune_Position_X[1]), I2R(udg_Rune_Position_Y[1])), "Effects\\MistAura.mdx")
    AddSpecialEffectLocBJ(Location(I2R(udg_Rune_Position_X[2]), I2R(udg_Rune_Position_Y[2])), "Effects\\MistAura.mdx")
    AddSpecialEffectLocBJ(Location(I2R(udg_Rune_Position_X[3]), I2R(udg_Rune_Position_Y[3])), "Effects\\MistAura.mdx")
    AddSpecialEffectLocBJ(Location(I2R(udg_Rune_Position_X[1]), I2R(udg_Rune_Position_Y[1])), "Effects\\GreenRing.mdx")
    bj_forLoopAIndex = 1
    bj_forLoopAIndexEnd = CountPlayersInForceBJ(udg_IGRAET)
    loop
        exitwhen bj_forLoopAIndex > bj_forLoopAIndexEnd
        CreateNUnitsAtLoc(1, 'h00E', Player($F), Location(udg_Rune_On_Base_Dummy_X[bj_forLoopAIndex], udg_Rune_On_Base_Dummy_Y[bj_forLoopAIndex]), bj_UNIT_FACING)
        AddSpecialEffectTargetUnitBJ("origin", bj_lastCreatedUnit, udg_Rune_On_Base_Effect_String[bj_forLoopAIndex])
        SetUnitFlyHeight(bj_lastCreatedUnit, -50., .0)
        udg_Rune_On_Base_Effect[bj_forLoopAIndex] = bj_lastCreatedEffect
        udg_Rune_On_Base_Dummy[bj_forLoopAIndex] = bj_lastCreatedUnit
        bj_forLoopAIndex = bj_forLoopAIndex + 1
    endloop
endfunction

function InitTrig_Messager
    gg_trg_Messager = CreateTrigger()
    TriggerRegisterTimerEventSingle(gg_trg_Messager, 8.)
    TriggerAddAction(gg_trg_Messager, function Trig_Messager_Actions)
endfunction
