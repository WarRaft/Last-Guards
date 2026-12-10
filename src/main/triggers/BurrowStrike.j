trigger gg_trg_BurrowStrike = null

function Trig_BurrowStrike_Move_Dest_Actions
    KillDestructable(GetEnumDestructable())
endfunction

function Trig_BurrowStrike_Move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    group gdamage = LoadGroupHandle(udg_hash, h, 2)
    integer wait3 = LoadInteger(udg_hash, h, 3)
    integer wait2 = LoadInteger(udg_hash, h, 4)
    integer wait = LoadInteger(udg_hash, h, 5)
    real face = LoadReal(udg_hash, h, 6)
    real time = LoadReal(udg_hash, h, 7)
    integer rewait = LoadInteger(udg_hash, h, 8)
    integer impale = LoadInteger(udg_hash, h, 9)
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    player p = GetOwningPlayer(caster)
    group g
    unit Picked
    real angle
    real angle2
    unit dammi
    boolean alife = true
    rect r
    unit dammief
    if GetUnitState(caster, UNIT_STATE_LIFE) < .405 then
        alife = false
    endif
    if wait3 > 0 then
        wait3 = wait3 - 1
        SaveInteger(udg_hash, h, 3, wait3)
    endif
    if wait3 <= 0 and wait > 0 then
        if wait == rewait then
            MoveUnit(caster, time, 400., .0, face, .0, true)
            PauseUnit(caster, true)
        endif
        wait = wait - 1
        SaveInteger(udg_hash, h, 5, wait)
        if impale < 5 then
            impale = impale + 1
        else
            impale = 0
            dammief = CreateUnit(p, 'h00U', x + 100. * Cos(face * bj_DEGTORAD), y + 100. * Sin(face * bj_DEGTORAD), GetRandomReal(.0, 360.))
            UnitApplyTimedLife(dammief, 'BTLF', 1.)
            SetUnitScale(dammief, 2., 2., 2.5)
            DestroyEffect(AddSpecialEffectTarget("Effects\\ImpaleMissTarget.mdl", dammief, "origin"))
        endif
        SaveInteger(udg_hash, h, 9, impale)
        r = Rect(x - 100., y - 100., x + 100., y + 100.)
        g = CreateGroup()
        EnumDestructablesInRect(r, null, function Trig_BurrowStrike_Move_Dest_Actions)
        GroupEnumUnitsInRange(g, x, y, 125., null)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, p) and IsUnitInGroup(Picked, gdamage) == false and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                GroupAddUnit(gdamage, Picked)
                DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\BloodElfSpellThiefBlood.mdl", Picked, "chest"))
                dammi = CreateUnit(p, 'h00U', x, y, .0)
                UnitApplyTimedLife(dammi, 'BTLF', 1.)
                UnitAddAbility(dammi, 'A01U')
                IssueTargetOrderById(dammi, $D007F, Picked)
                dammi = null
                if GetOwningPlayer(Picked) != Player($F) then
                    angle = bj_RADTODEG * Atan2(GetUnitY(Picked) - y, GetUnitX(Picked) - x)
                    angle2 = Atan2(y - GetUnitY(Picked), x - GetUnitX(Picked)) * bj_RADTODEG + 360.
                    if angle2 <= GetUnitFacing(caster) + 210. and angle2 >= GetUnitFacing(caster) + 180. then
                        angle = angle + 30.
                    endif
                    if angle2 <= GetUnitFacing(caster) + 180. and angle2 >= GetUnitFacing(caster) + 150. then
                        angle = angle - 30.
                    endif
                    MoveUnit(Picked, 1., 400., 400., angle, 200., false)
                endif
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        GroupClear(g)
        DestroyGroup(g)
        RemoveRect(r)
        SaveGroupHandle(udg_hash, h, 2, gdamage)
    endif
    if wait <= 0 and wait2 > 0 then
        if wait2 == $F then
            SetUnitAnimationByIndex(caster, $A)
        endif
        wait2 = wait2 - 1
        SaveInteger(udg_hash, h, 4, wait2)
    endif
    if wait2 <= 0 or alife == false then
        if alife then
            SetUnitAnimation(caster, "stand")
        endif
        PauseUnit(caster, false)
        SetUnitPathing(caster, true)
        GroupClear(gdamage)
        DestroyGroup(gdamage)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_BurrowStrike_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    unit target = GetSpellTargetUnit()
    real angle
    group gdamage = CreateGroup()
    location loc
    real tx
    real ty
    real dist
    real time
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    integer wait
    integer wait2 = 27
    integer wait3 = 30
    integer impale = 0
    SetUnitAnimation(caster, "stand")
    SetUnitPathing(caster, false)
    SetUnitAnimationByIndex(caster, 8)
    SetUnitTimeScale(caster, 1.)
    UnitPeriodicPostionMove(caster, .03, .5)
    if target == null then
        loc = GetSpellTargetLoc()
        tx = GetLocationX(loc)
        ty = GetLocationY(loc)
    else
        tx = GetUnitX(target)
        ty = GetUnitY(target)
    endif
    angle = bj_RADTODEG * Atan2(ty - y, tx - x)
    dist = SquareRoot((tx - x) * (tx - x) + (ty - y) * (ty - y))
    if target == caster then
        angle = GetUnitFacing(caster)
        dist = 800.
    endif
    time = dist / 400.
    wait = R2I(dist / 12.)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveGroupHandle(udg_hash, h, 2, gdamage)
    SaveInteger(udg_hash, h, 3, wait3)
    SaveInteger(udg_hash, h, 4, wait2)
    SaveInteger(udg_hash, h, 5, wait)
    SaveReal(udg_hash, h, 6, angle)
    SaveReal(udg_hash, h, 7, time)
    SaveInteger(udg_hash, h, 8, wait)
    SaveInteger(udg_hash, h, 9, impale)
    TimerStart(t, .03, true, function Trig_BurrowStrike_Move_Actions)
    SetUnitAnimationByIndex(caster, 8)
    PauseUnit(caster, true)
    SetUnitAnimationByIndex(caster, 8)
    RemoveLocation(loc)
endfunction

function Trig_BurrowStrike_Conditions returns boolean
    return GetSpellAbilityId() == 'A0NO'
endfunction

function InitTrig_BurrowStrike
    integer index = 0
    gg_trg_BurrowStrike = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_BurrowStrike, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_BurrowStrike, Condition(function Trig_BurrowStrike_Conditions))
    TriggerAddAction(gg_trg_BurrowStrike, function Trig_BurrowStrike_Actions)
endfunction
