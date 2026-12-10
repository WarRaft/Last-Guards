trigger gg_trg_Ram_Board = null

function Trig_Ram_Board_Move_Dest_Actions
    KillDestructable(GetEnumDestructable())
endfunction

function Trig_Ram_Board_Move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    group gdamage = LoadGroupHandle(udg_hash, h, 2)
    real damage = LoadReal(udg_hash, h, 3)
    integer lvlstun = LoadInteger(udg_hash, h, 4)
    integer wait = LoadInteger(udg_hash, h, 5)
    real face = LoadReal(udg_hash, h, 6)
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    player p = GetOwningPlayer(caster)
    group g = CreateGroup()
    unit Picked
    real angle
    real angle2
    unit dammi
    boolean alife = true
    rect r = Rect(x - 100., y - 100., x + 100., y + 100.)
    EnumDestructablesInRect(r, null, function Trig_Ram_Board_Move_Dest_Actions)
    if GetUnitState(caster, UNIT_STATE_LIFE) < .405 then
        alife = false
    endif
    if wait > 0 and alife then
        wait = wait - 1
        SaveInteger(udg_hash, h, 5, wait)
        SetUnitFacing(caster, face)
        SetUnitAnimationByIndex(caster, 8)
        GroupEnumUnitsInRange(g, x, y, 125., null)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, p) and IsUnitInGroup(Picked, gdamage) == false and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                GroupAddUnit(gdamage, Picked)
                DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\BloodElfSpellThiefBlood.mdl", Picked, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Human\\StormBolt\\StormBoltMissile.mdl", Picked, "chest"))
                dammi = CreateUnit(p, 'h00U', x, y, .0)
                UnitApplyTimedLife(dammi, 'BTLF', .5)
                UnitAddAbility(dammi, 'A0EX')
                SetUnitAbilityLevel(dammi, 'A0EX', lvlstun)
                IssueTargetOrderById(dammi, $D007F, Picked)
                UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                dammi = null
                angle = bj_RADTODEG * Atan2(GetUnitY(Picked) - y, GetUnitX(Picked) - x)
                angle2 = Atan2(y - GetUnitY(Picked), x - GetUnitX(Picked)) * bj_RADTODEG + 360.
                if angle2 <= GetUnitFacing(caster) + 210. and angle2 >= GetUnitFacing(caster) + 180. then
                    angle = angle + 30.
                endif
                if angle2 <= GetUnitFacing(caster) + 180. and angle2 >= GetUnitFacing(caster) + 150. then
                    angle = angle - 30.
                endif
                MoveUnit(Picked, 1., 400., 400., angle, .0, false)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        SaveGroupHandle(udg_hash, h, 2, gdamage)
    else
        if alife then
            if LoadBoolean(udg_hash, GetHandleId(caster), 1) then
                SetUnitAnimation(caster, "Stand Defend")
            else
                SetUnitAnimation(caster, "stand")
            endif
        endif
        SetUnitPathing(caster, true)
        SetUnitTimeScale(caster, 1.)
        GroupClear(gdamage)
        DestroyGroup(gdamage)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
    GroupClear(g)
    DestroyGroup(g)
    RemoveRect(r)
endfunction

function Trig_Ram_Board_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    unit target = GetSpellTargetUnit()
    real angle
    group gdamage = CreateGroup()
    integer lvlstun = 1
    integer lvl = GetUnitAbilityLevel(caster, 'A0EZ')
    integer stuck = 0
    timer tstuck
    real damage = 15. + 35. * lvl + GetHeroStr(caster, true) * (.5 + .25 * lvl)
    location loc
    real tx
    real ty
    real dist
    real time
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    SetUnitAnimation(caster, "stand")
    SetUnitPathing(caster, false)
    SetUnitAnimationByIndex(caster, 8)
    SetUnitTimeScale(caster, 2.)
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
        dist = 750.
    endif
    time = dist / 500.
    MoveUnit(caster, time, 500., .0, angle, .0, true)
    if GetUnitAbilityLevel(caster, 'A0ET') > 0 then
        if LoadBoolean(udg_hash, GetHandleId(caster), 1) == false then
            damage = damage * 1.3
        else
            lvlstun = 2
        endif
    endif
    if HaveSavedHandle(udg_hash, GetHandleId(caster), 59) then
        tstuck = LoadTimerHandle(udg_hash, GetHandleId(caster), 59)
        stuck = LoadInteger(udg_hash, GetHandleId(tstuck), 1)
        if GetRandomInt(1, $A) <= stuck then
            UnitRemoveAbility(caster, 'A0EZ')
            UnitAddAbility(caster, 'A0EZ')
            SetUnitAbilityLevel(caster, 'A0EZ', lvl)
            CreateTexttag("|cFFFF4B00Refresh Ability|r", .023, $FF, x - 75., y, .0, .0, .035, 3.5)
        endif
    endif
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveGroupHandle(udg_hash, h, 2, gdamage)
    SaveReal(udg_hash, h, 3, damage)
    SaveInteger(udg_hash, h, 4, lvlstun)
    SaveInteger(udg_hash, h, 5, R2I(dist / 15.))
    SaveReal(udg_hash, h, 6, angle)
    TimerStart(t, .03, true, function Trig_Ram_Board_Move_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Ram_Board_Conditions returns boolean
    return GetSpellAbilityId() == 'A0EZ'
endfunction

function InitTrig_Ram_Board
    integer index = 0
    gg_trg_Ram_Board = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Ram_Board, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Ram_Board, Condition(function Trig_Ram_Board_Conditions))
    TriggerAddAction(gg_trg_Ram_Board, function Trig_Ram_Board_Actions)
endfunction
