trigger gg_trg_Dash = null

function Trig_Dash_Dest_Actions
    KillDestructable(GetEnumDestructable())
endfunction

function Trig_Dash_Move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    group gdamage = LoadGroupHandle(udg_hash, h, 2)
    real damage = LoadReal(udg_hash, h, 3)
    integer lvl = LoadInteger(udg_hash, h, 4)
    integer wait = LoadInteger(udg_hash, h, 5)
    real face = LoadReal(udg_hash, h, 6)
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    player p = GetOwningPlayer(caster)
    group g = CreateGroup()
    unit Picked
    unit dammi
    boolean alife = true
    rect r = Rect(x - 100., y - 100., x + 100., y + 100.)
    EnumDestructablesInRect(r, null, function Trig_Dash_Dest_Actions)
    if GetUnitState(caster, UNIT_STATE_LIFE) < .405 then
        alife = false
    endif
    if wait > 0 and alife then
        wait = wait - 1
        SaveInteger(udg_hash, h, 5, wait)
        SetUnitFacing(caster, face)
        if wait - wait / 5 * 5 == 0 then
            SetUnitAnimationByIndex(caster, 6)
        endif
        GroupEnumUnitsInRange(g, x, y, 125., null)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, p) and IsUnitInGroup(Picked, gdamage) == false and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                GroupAddUnit(gdamage, Picked)
                DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\BloodElfSpellThiefBlood.mdl", Picked, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodPeasant.mdl", Picked, "origin"))
                DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Critters\\Albatross\\CritterBloodAlbatross.mdl", Picked, "origin"))
                dammi = CreateUnit(p, 'h00U', x, y, .0)
                UnitApplyTimedLife(dammi, 'BTLF', .5)
                UnitAddAbility(dammi, 'A0P1')
                SetUnitAbilityLevel(dammi, 'A0P1', lvl)
                IssueTargetOrderById(dammi, $D006B, Picked)
                UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                dammi = null
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        SaveGroupHandle(udg_hash, h, 2, gdamage)
    else
        SetUnitPathing(caster, true)
        SetUnitTimeScale(caster, 1.)
        SetUnitAnimation(caster, "stand")
        GroupClear(gdamage)
        DestroyGroup(gdamage)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
    GroupClear(g)
    DestroyGroup(g)
    RemoveRect(r)
endfunction

function Trig_Dash_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    unit target = GetSpellTargetUnit()
    real angle
    group gdamage = CreateGroup()
    integer lvl = GetUnitAbilityLevel(caster, 'A0P0')
    real damage = 10. + 30. * lvl + GetHeroAgi(caster, true) * (.3 + .5 * lvl)
    location loc
    real tx
    real ty
    real dist
    real time
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    SetUnitAnimation(caster, "stand")
    SetUnitPathing(caster, false)
    SetUnitAnimationByIndex(caster, 6)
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
        dist = 900.
    endif
    time = dist / 900.
    MoveUnit(caster, time, 900., .0, angle, .0, true)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveGroupHandle(udg_hash, h, 2, gdamage)
    SaveReal(udg_hash, h, 3, damage)
    SaveInteger(udg_hash, h, 4, lvl)
    SaveInteger(udg_hash, h, 5, R2I(dist / 27))
    SaveReal(udg_hash, h, 6, angle)
    TimerStart(t, .03, true, function Trig_Dash_Move_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Dash_Conditions returns boolean
    return GetSpellAbilityId() == 'A0P0'
endfunction

function InitTrig_Dash
    integer index = 0
    gg_trg_Dash = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Dash, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Dash, Condition(function Trig_Dash_Conditions))
    TriggerAddAction(gg_trg_Dash, function Trig_Dash_Actions)
endfunction

function Trig_Dash_Remove_Damge_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    integer alldamage = LoadInteger(udg_hash, h, 2)
    effect ef = LoadEffectHandle(udg_hash, h, 3)
    SetAttackAbilityLevel(caster, -alldamage)
    DestroyEffect(ef)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction
