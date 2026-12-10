integer udg_count = 0
trigger gg_trg_MobsAttackBase = null

function Trig_MobsAttackBase_Actions
    integer wavenumber = udg_Nomer_samoi_volni
    integer players = CountPlayersInForceBJ(udg_IGRAET)
    integer count = 2
    integer count2 = 1
    integer count3 = 3
    integer array mobscount
    integer array mobscount2
    integer array mobscount3
    integer numbergroup = udg_number_of_otriad_mobs
    real xc = GetRectCenterX(gg_rct_cast_magi)
    real yc = GetRectCenterY(gg_rct_cast_magi)
    rect array rct
    real array x
    real array y
    real array x1type
    real array y1type
    real array x2type
    real array y2type
    real array angle
    unit mob
    integer lopa = 1
    integer lopb = 1
    integer id1 = udg_Wave_Unit_tape[4 * wavenumber - 3]
    integer id2 = udg_Wave_Unit_tape[4 * wavenumber - 2]
    integer id3 = udg_Wave_Unit_tape[4 * wavenumber - 1]
    integer mobsrandom
    integer array multiplayers
    real dist = .0
    integer perekluchatel = 1
    player array p
    unit dammi
    if numbergroup == 3 then
        count = count * 2
        count2 = count2 * 2
    endif
    if players >= 1 and players <= 2 then
        multiplayers[1] = 1
    endif
    if players >= 3 and players <= 4 then
        multiplayers[1] = 2
    endif
    if players >= 5 and players <= 9 then
        multiplayers[1] = 3
    endif
    if players >= 2 and players <= 3 then
        multiplayers[2] = 1
    endif
    if players >= 4 and players <= 5 then
        multiplayers[2] = 2
    endif
    if players >= 6 and players <= 9 then
        multiplayers[2] = 3
    endif
    if players >= 7 and players <= 9 then
        multiplayers[3] = players - 6
    endif
    if udg_Integer_Creep_On_Line_Spawn[1] != 0 or udg_Integer_Creep_On_Line_Spawn[2] != 0 or udg_Integer_Creep_On_Line_Spawn[3] != 0 then
        multiplayers[1] = udg_Integer_Creep_On_Line_Spawn[1]
        multiplayers[2] = udg_Integer_Creep_On_Line_Spawn[2]
        multiplayers[3] = udg_Integer_Creep_On_Line_Spawn[3]
    endif
    mobsrandom = 0
    if count * multiplayers[1] > 0 then
        mobscount[1] = count * multiplayers[1] + mobsrandom
        mobscount2[1] = count2 * multiplayers[1] + mobsrandom
        mobscount3[1] = count3 * multiplayers[1] + mobsrandom
        udg_Temp_Location[1] = GetRectCenter(gg_rct_Portal_3_up_Start)
        PlaySoundAtPointBJ(udg_Game_Sound[16], 100., udg_Temp_Location[1], .0)
        RemoveLocation(udg_Temp_Location[1])
        udg_Temp_Location[1] = null
    endif
    if count * multiplayers[2] > 0 then
        mobscount[2] = count * multiplayers[2] + mobsrandom
        mobscount2[2] = count2 * multiplayers[2] + mobsrandom
        mobscount3[2] = count3 * multiplayers[2] + mobsrandom
        udg_Temp_Location[1] = GetRectCenter(gg_rct_Portal_2_down_right_Start)
        PlaySoundAtPointBJ(udg_Game_Sound[16], 100., udg_Temp_Location[1], .0)
        RemoveLocation(udg_Temp_Location[1])
        udg_Temp_Location[1] = null
    endif
    if count * multiplayers[3] > 0 then
        mobscount[3] = count * multiplayers[3] + mobsrandom
        mobscount2[3] = count2 * multiplayers[3] + mobsrandom
        mobscount3[3] = count3 * multiplayers[3] + mobsrandom
        udg_Temp_Location[1] = GetRectCenter(gg_rct_Portal_1_down_left_Start)
        PlaySoundAtPointBJ(udg_Game_Sound[16], 100., udg_Temp_Location[1], .0)
        RemoveLocation(udg_Temp_Location[1])
        udg_Temp_Location[1] = null
    endif
    rct[1] = gg_rct_Portal_3_up_Start
    rct[2] = gg_rct_Portal_2_down_right_Start
    rct[3] = gg_rct_Portal_1_down_left_Start
    x[1] = GetRectCenterX(rct[1])
    x[2] = GetRectCenterX(rct[2])
    x[3] = GetRectCenterX(rct[3])
    y[1] = GetRectCenterY(rct[1])
    y[2] = GetRectCenterY(rct[2])
    y[3] = GetRectCenterY(rct[3])
    angle[1] = -90.
    angle[2] = 123.
    angle[3] = 50.
    x1type[1] = x[1] + 150. * Cos(angle[1] * bj_DEGTORAD)
    x1type[2] = x[2] + 150. * Cos(angle[2] * bj_DEGTORAD)
    x1type[3] = x[3] + 150. * Cos(angle[3] * bj_DEGTORAD)
    y1type[1] = y[1] + 150. * Sin(angle[1] * bj_DEGTORAD)
    y1type[2] = y[2] + 150. * Sin(angle[2] * bj_DEGTORAD)
    y1type[3] = y[3] + 150. * Sin(angle[3] * bj_DEGTORAD)
    if wavenumber == 'd' then
        mobscount[1] = R2I(mobscount[1] * 1.5 + .5)
        mobscount[2] = R2I(mobscount[2] * 1.5 + .5)
        mobscount[3] = R2I(mobscount[3] * 1.5 + .5)
        mobscount2[1] = R2I(mobscount2[1] * 1.5 + .5)
        mobscount2[2] = R2I(mobscount2[2] * 1.5 + .5)
        mobscount2[3] = R2I(mobscount2[3] * 1.5 + .5)
        mobscount3[1] = R2I(mobscount3[1] * 1.5 + .5)
        mobscount3[2] = R2I(mobscount3[2] * 1.5 + .5)
        mobscount3[3] = R2I(mobscount3[3] * 1.5 + .5)
    endif
    if wavenumber == 'd' then
        mobscount[1] = R2I(mobscount[1] / 2. + .5)
        mobscount[2] = R2I(mobscount[2] / 2. + .5)
        mobscount[3] = R2I(mobscount[3] / 2. + .5)
        mobscount2[1] = R2I(mobscount2[1] / 2. + .5)
        mobscount2[2] = R2I(mobscount2[2] / 2. + .5)
        mobscount2[3] = R2I(mobscount2[3] / 2. + .5)
        mobscount3[1] = R2I(mobscount3[1] / 2. + .5)
        mobscount3[2] = R2I(mobscount3[2] / 2. + .5)
        mobscount3[3] = R2I(mobscount3[3] / 2. + .5)
    endif
    p[1] = Player(9)
    p[2] = Player($A)
    p[3] = Player($B)
    loop
        exitwhen lopa > 3
        if mobscount[lopa] > 0 then
            dammi = CreateUnit(Player($B), 'h00U', x1type[lopa], y1type[lopa], .0)
            UnitApplyTimedLife(dammi, 'BTLF', 2.)
            SetUnitScale(dammi, 2., 2., 2.)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Demon\\DarkPortal\\DarkPortalTarget.mdl", dammi, "origin"))
            dammi = null
            loop
                exitwhen lopb > mobscount[lopa]
                if perekluchatel == 1 then
                    perekluchatel = -1
                else
                    if perekluchatel == -1 then
                        perekluchatel = 1
                    endif
                endif
                dist = dist + 32.
                mob = CreateUnit(p[lopa], id1, x1type[lopa] + dist * Cos((angle[lopa] + perekluchatel * 90.) * bj_DEGTORAD), y1type[lopa] + dist * Sin((angle[lopa] + perekluchatel * 90.) * bj_DEGTORAD), angle[lopa])
                udg_count = udg_count + 1
                IssuePointOrderById(mob, $D000F, xc, yc)
                SaveBoolean(udg_hash, GetHandleId(mob), 83, true)
                mob = null
                lopb = lopb + 1
            endloop
        endif
        dist = .0
        lopb = 1
        lopa = lopa + 1
    endloop
    lopa = 1
    lopb = 1
    if numbergroup >= 1 then
        x2type[1] = x[1] + 60. * Cos(angle[1] * bj_DEGTORAD)
        x2type[2] = x[2] + 60. * Cos(angle[2] * bj_DEGTORAD)
        x2type[3] = x[3] + 60. * Cos(angle[3] * bj_DEGTORAD)
        y2type[1] = y[1] + 60. * Sin(angle[1] * bj_DEGTORAD)
        y2type[2] = y[2] + 60. * Sin(angle[2] * bj_DEGTORAD)
        y2type[3] = y[3] + 60. * Sin(angle[3] * bj_DEGTORAD)
        loop
            exitwhen lopa > 3
            loop
                exitwhen lopb > mobscount2[lopa]
                if perekluchatel == 1 then
                    perekluchatel = -1
                else
                    if perekluchatel == -1 then
                        perekluchatel = 1
                    endif
                endif
                dist = dist + 30.
                mob = CreateUnit(p[lopa], id2, x2type[lopa] + dist * Cos((angle[lopa] + perekluchatel * 90.) * bj_DEGTORAD), y2type[lopa] + dist * Sin((angle[lopa] + perekluchatel * 90.) * bj_DEGTORAD), angle[lopa])
                udg_count = udg_count + 1
                SaveBoolean(udg_hash, GetHandleId(mob), 83, true)
                IssuePointOrderById(mob, $D000F, xc, yc)
                mob = null
                lopb = lopb + 1
            endloop
            dist = .0
            lopb = 1
            lopa = lopa + 1
        endloop
        lopa = 1
        lopb = 1
    endif
    if numbergroup == 2 then
        loop
            exitwhen lopa > 3
            loop
                exitwhen lopb > mobscount3[lopa]
                udg_count = udg_count + 1
                mob = CreateUnit(p[lopa], id3, x[lopa] - 25. * Cos(angle[lopa] * bj_DEGTORAD), y[lopa] - 25. * Sin(angle[lopa] * bj_DEGTORAD), angle[lopa])
                IssuePointOrderById(mob, $D000F, xc, yc)
                SaveBoolean(udg_hash, GetHandleId(mob), 83, true)
                mob = null
                lopb = lopb + 1
            endloop
            lopb = 1
            lopa = lopa + 1
        endloop
        lopa = 1
        lopb = 1
    endif
    if numbergroup == 3 then
        if IsPlayerInForce(GetLocalPlayer(), udg_IGRAET) then
            DisplayTextToPlayer(GetLocalPlayer(), 0, 0, "|cFFFF0000БОСС!!!|r")
            SoundForPlayer(GetLocalPlayer(), 6)
        endif
        loop
            exitwhen lopa > 3
            if mobscount[lopa] > 0 then
                udg_count = udg_count + 1
                mob = CreateUnit(p[lopa], udg_Wave_Unit_tape[4 * wavenumber], x[lopa] - 25. * Cos(angle[lopa] * bj_DEGTORAD), y[lopa] - 25. * Sin(angle[lopa] * bj_DEGTORAD), angle[lopa])
                IssuePointOrderById(mob, $D000F, xc, yc)
                SaveBoolean(udg_hash, GetHandleId(mob), 83, true)
                mob = null
            endif
            lopa = lopa + 1
        endloop
        lopa = 1
    endif
    p[1] = null
    p[2] = null
    p[3] = null
    udg_Wave_Progress_for_MultiBoard = udg_Wave_Progress_for_MultiBoard + 1
    MultiboardSetItemValueBJ(udg_MultiBoard, 3, udg_CountPlayers + 3, "|Cfffed312" + I2S(udg_Wave_Progress_for_MultiBoard) + "|r|cFF969696/|r|Cfffed3129|r")
    StartTimerBJ(udg_TimerMobsAttackBase, false, udg_Time_Before_Creeps_Spawn)
endfunction

function InitTrig_MobsAttackBase
    gg_trg_MobsAttackBase = CreateTrigger()
    TriggerRegisterTimerExpireEvent(gg_trg_MobsAttackBase, udg_TimerMobsAttackBase)
    TriggerAddAction(gg_trg_MobsAttackBase, function Trig_MobsAttackBase_Actions)
endfunction
