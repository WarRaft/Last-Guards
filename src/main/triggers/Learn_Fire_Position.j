trigger gg_trg_Learn_Fire_Position = null

function Trig_Learn_Fire_Position_Actions_Timer
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit hero = LoadUnitHandle(udg_hash, h, 1)
    real time = LoadReal(udg_hash, h, 2)
    boolean alife = LoadBoolean(udg_hash, h, 3)
    boolean circlego = LoadBoolean(udg_hash, h, 4)
    boolean maximum = LoadBoolean(udg_hash, h, 9)
    real xold = LoadReal(udg_hash, h, 5)
    real yold = LoadReal(udg_hash, h, 6)
    real xnew
    real ynew
    integer hhero = GetHandleId(hero)
    integer attackold = LoadInteger(udg_hash, hhero, $B2)
    integer lvl = GetUnitAbilityLevel(hero, 'A0QV')
    integer attacknew
    effect ef
    unit dammi
    if GetUnitState(hero, UNIT_STATE_LIFE) > .405 and alife then
        xnew = GetUnitX(hero)
        ynew = GetUnitY(hero)
        if RAbsBJ(xnew - xold) < 125. and RAbsBJ(ynew - yold) < 125. then
            if time < 10. then
                time = time + .1
                SaveReal(udg_hash, h, 2, time)
            endif
            if time >= 3. then
                if circlego == false then
                    circlego = true
                    SaveBoolean(udg_hash, h, 4, circlego)
                    dammi = CreateUnit(GetOwningPlayer(hero), 'h00U', xnew, ynew, .0)
                    SetUnitScale(dammi, 3., 3., 3.)
                    ef = AddSpecialEffectTarget("Effects\\CircleOutBuff.mdx", dammi, "origin")
                    SaveEffectHandle(udg_hash, h, 7, ef)
                    SaveUnitHandle(udg_hash, h, $A, dammi)
                    ef = null
                    AddProgressBar(hero, 230., 1.1, 7., true, true, 'v', $C0, $C0, $C0)
                endif
                if maximum == false and time >= 10. then
                    maximum = true
                    SaveBoolean(udg_hash, h, 9, maximum)
                    SaveBoolean(udg_hash, GetHandleId(hero), $B3, true)
                    ef = AddSpecialEffectTarget("Effects\\Fire Uber.mdx", hero, "weapon")
                    SaveEffectHandle(udg_hash, h, 8, ef)
                endif
                attacknew = (3 + 2 * lvl) * R2I(time - 3.)
                if attackold != attacknew then
                    SetAttackAbilityLevel(hero, attacknew - attackold)
                    SetAttackSpeedAbilityLevel(hero, attacknew - attackold)
                    SaveInteger(udg_hash, hhero, $B2, attacknew)
                endif
            endif
        else
            xold = xnew
            yold = ynew
            SaveReal(udg_hash, h, 5, xold)
            SaveReal(udg_hash, h, 6, yold)
            if time >= 3. then
                SetAttackAbilityLevel(hero, -attackold)
                SetAttackSpeedAbilityLevel(hero, -attackold)
                SaveInteger(udg_hash, hhero, $B2, 0)
                if circlego then
                    circlego = false
                    SaveBoolean(udg_hash, h, 4, circlego)
                    dammi = LoadUnitHandle(udg_hash, h, $A)
                    ef = LoadEffectHandle(udg_hash, h, 7)
                    DestroyEffect(ef)
                    ef = null
                    KillUnit(dammi)
                    RemoveUnit(LoadUnitHandle(udg_hash, GetHandleId(hero), 'v'))
                endif
                if maximum then
                    maximum = false
                    SaveBoolean(udg_hash, h, 9, maximum)
                    SaveBoolean(udg_hash, GetHandleId(hero), $B3, false)
                    ef = LoadEffectHandle(udg_hash, h, 8)
                    DestroyEffect(ef)
                endif
            endif
            time = .0
            SaveReal(udg_hash, h, 2, time)
        endif
    endif
endfunction

function Trig_Learn_Fire_Position_Actions
    integer lvl = GetUnitAbilityLevel(GetLearningUnit(), 'A0QV')
    timer t
    integer h
    unit hero = GetLearningUnit()
    if lvl == 1 then
        t = CreateTimer()
        h = GetHandleId(t)
        SaveUnitHandle(udg_hash, h, 1, hero)
        SaveReal(udg_hash, h, 2, .0)
        SaveBoolean(udg_hash, h, 3, true)
        SaveBoolean(udg_hash, h, 4, false)
        SaveReal(udg_hash, h, 5, GetUnitX(hero))
        SaveReal(udg_hash, h, 6, GetUnitY(hero))
        SaveBoolean(udg_hash, h, 9, false)
        TimerStart(t, .1, true, function Trig_Learn_Fire_Position_Actions_Timer)
    endif
endfunction

function Trig_Learn_Fire_Position_Conditions returns boolean
    return GetUnitTypeId(GetLearningUnit()) != 'h00U' and GetLearnedSkill() == 'A0QV' and IsUnitIllusion(GetLearningUnit()) == false
endfunction

function InitTrig_Learn_Fire_Position
    integer index = 0
    gg_trg_Learn_Fire_Position = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Learn_Fire_Position, Player(index), EVENT_PLAYER_HERO_SKILL, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Learn_Fire_Position, Condition(function Trig_Learn_Fire_Position_Conditions))
    TriggerAddAction(gg_trg_Learn_Fire_Position, function Trig_Learn_Fire_Position_Actions)
endfunction
