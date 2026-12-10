function StunUnitTimed_Periodic
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit dammi = LoadUnitHandle(udg_hash, h, 1)
    unit target = LoadUnitHandle(udg_hash, h, 2)
    integer stun100 = LoadInteger(udg_hash, h, 3)
    integer stun10 = LoadInteger(udg_hash, h, 4)
    integer stun1 = LoadInteger(udg_hash, h, 5)
    integer stunstage = LoadInteger(udg_hash, h, 6)
    stunstage = stunstage + 1
    SaveInteger(udg_hash, h, 6, stunstage)
    if stunstage == 1 then
        if GetUnitAbilityLevel(dammi, 'A0H4') > 0 then
            IssueTargetOrderById(dammi, $D007F, target)
        endif
        TimerStart(t, stun100 * 1., false, function StunUnitTimed_Periodic)
    endif
    if stunstage == 2 then
        if GetUnitAbilityLevel(dammi, 'A0H5') > 0 then
            IssueTargetOrderById(dammi, $D0107, target)
        endif
        TimerStart(t, stun10 * .1, false, function StunUnitTimed_Periodic)
    endif
    if stunstage == 3 then
        if GetUnitAbilityLevel(dammi, 'A0H6') > 0 then
            IssueTargetOrderById(dammi, $D011C, target)
        endif
        TimerStart(t, stun1 * .01, false, function StunUnitTimed_Periodic)
    endif
    if stunstage >= 4 then
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function StunUnitTimed takes unit target, real time
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    unit dammi = CreateUnit(Player($F), 'h00U', GetUnitX(target), GetUnitY(target), .0)
    integer stun100
    integer stun10
    integer stun1
    integer stunstage = 0
    if time >= 10. then
        time = 9.99
    endif
    stun100 = R2I(time)
    stun10 = R2I((time - stun100) * $A)
    stun1 = R2I(time * 'd') - stun100 * 'd' - stun10 * $A
    if stun100 > 0 then
        UnitAddAbility(dammi, 'A0H4')
        SetUnitAbilityLevel(dammi, 'A0H4', stun100)
    endif
    if stun10 > 0 then
        UnitAddAbility(dammi, 'A0H5')
        SetUnitAbilityLevel(dammi, 'A0H5', stun10)
    endif
    if stun1 > 0 then
        UnitAddAbility(dammi, 'A0H6')
        SetUnitAbilityLevel(dammi, 'A0H6', stun1)
    endif
    UnitApplyTimedLife(dammi, 'BTLF', I2R(stun100) + 2.)
    SaveUnitHandle(udg_hash, h, 1, dammi)
    SaveUnitHandle(udg_hash, h, 2, target)
    SaveInteger(udg_hash, h, 3, stun100)
    SaveInteger(udg_hash, h, 4, stun10)
    SaveInteger(udg_hash, h, 5, stun1)
    SaveInteger(udg_hash, h, 6, stunstage)
    TimerStart(t, .0, false, function StunUnitTimed_Periodic)
endfunction
