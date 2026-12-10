trigger gg_trg_Infernal_Ram = null

function Trig_Infernal_Ram_Periodic_Dest_Actions
    KillDestructable(GetEnumDestructable())
endfunction

function Trig_Infernal_Ram_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    real damage = LoadReal(udg_hash, h, 3)
    group gdamage = LoadGroupHandle(udg_hash, h, 4)
    integer wait = LoadInteger(udg_hash, h, 5)
    real face = LoadReal(udg_hash, h, 6)
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    real xzahvat = x + 50. * Cos(face * bj_DEGTORAD)
    real yzahvat = y + 50. * Sin(face * bj_DEGTORAD)
    player p = GetOwningPlayer(caster)
    group g = CreateGroup()
    unit Picked
    unit dammi
    effect ef
    rect r
    if wait > 0 and GetUnitState(caster, UNIT_STATE_LIFE) > .405 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 5, wait)
        r = Rect(xzahvat - 125., yzahvat - 125., xzahvat + 125., yzahvat + 125.)
        EnumDestructablesInRect(r, null, function Trig_Infernal_Ram_Periodic_Dest_Actions)
        if IsTerrainPathable(x + 25. * Cos(face * bj_DEGTORAD), y + 25. * Sin(face * bj_DEGTORAD), PATHING_TYPE_FLYABILITY) == false then
            SetUnitPosition(caster, x + 25. * Cos(face * bj_DEGTORAD), y + 25. * Sin(face * bj_DEGTORAD))
        endif
        SetUnitFacing(caster, face)
        GroupEnumUnitsInRange(g, x + 75. * Cos(face * bj_DEGTORAD), y + 75. * Sin(face * bj_DEGTORAD), 110., null)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitInGroup(Picked, udg_PortalCastersMagi) == false and IsUnitEnemy(Picked, p) and IsUnitInGroup(Picked, gdamage) == false and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                UnitPeriodicPostionMove(Picked, .03, wait * .03)
                GroupAddUnit(gdamage, Picked)
                DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Undead\\UndeadBlood\\UndeadBloodNecromancer.mdl", Picked, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\RedDragonBreath\\RedDragonMissile.mdl", Picked, "chest"))
                SetUnitPathing(Picked, false)
                MoveUnit(Picked, wait * .03, 833.3, .0, face, .0, true)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
    endif
    Picked = null
    if wait <= 0 or GetUnitState(caster, UNIT_STATE_LIFE) < .405 then
        loop
            Picked = FirstOfGroup(gdamage)
            exitwhen Picked == null
            SetUnitPosition(Picked, GetUnitX(Picked), GetUnitY(Picked))
            dammi = CreateUnit(p, 'h00U', x, y, .0)
            UnitApplyTimedLife(dammi, 'BTLF', 1.)
            UnitAddAbility(dammi, 'A0GJ')
            IssueTargetOrderById(dammi, $D006B, Picked)
            UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
            SetUnitPathing(Picked, true)
            dammi = null
            GroupRemoveUnit(gdamage, Picked)
        endloop
        SetUnitAnimation(caster, "stand")
        SetUnitPathing(caster, true)
        SetUnitTimeScale(caster, 1.)
        PauseUnit(caster, false)
        ef = LoadEffectHandle(udg_hash, h, 7)
        DestroyEffect(ef)
        ef = LoadEffectHandle(udg_hash, h, 8)
        DestroyEffect(ef)
        GroupClear(gdamage)
        DestroyGroup(gdamage)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
        IssuePointOrderById(caster, $D0079, x + 50. * Cos(face * bj_DEGTORAD), y + 50. * Sin(face * bj_DEGTORAD))
    endif
    GroupClear(g)
    DestroyGroup(g)
    RemoveRect(r)
endfunction

function Trig_Infernal_Ram_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    unit target = GetSpellTargetUnit()
    real angle
    real damage = 800.
    location loc
    real tx
    real ty
    real dist
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    effect ef
    group gdamage = CreateGroup()
    if target == null then
        loc = GetSpellTargetLoc()
        tx = GetLocationX(loc)
        ty = GetLocationY(loc)
    else
        tx = GetUnitX(target)
        ty = GetUnitY(target)
    endif
    SetUnitAnimation(caster, "stand")
    SetUnitPathing(caster, false)
    SetUnitTimeScale(caster, 3.25)
    PauseUnit(caster, true)
    SetUnitAnimationByIndex(caster, 1)
    angle = bj_RADTODEG * Atan2(ty - y, tx - x)
    dist = SquareRoot((tx - x) * (tx - x) + (ty - y) * (ty - y)) + 100.
    SetUnitFacing(caster, angle)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveReal(udg_hash, h, 3, damage)
    SaveGroupHandle(udg_hash, h, 4, gdamage)
    SaveInteger(udg_hash, h, 5, R2I(dist / 25.))
    SaveReal(udg_hash, h, 6, angle)
    ef = AddSpecialEffectTarget("Environment\\LargeBuildingFire\\LargeBuildingFire1.mdl", caster, "chest")
    SaveEffectHandle(udg_hash, h, 7, ef)
    ef = AddSpecialEffectTarget("Environment\\LargeBuildingFire\\LargeBuildingFire1.mdl", caster, "head")
    SaveEffectHandle(udg_hash, h, 8, ef)
    TimerStart(t, .03, true, function Trig_Infernal_Ram_Periodic_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Infernal_Ram_Conditions returns boolean
    return GetSpellAbilityId() == 'A0GI'
endfunction

function InitTrig_Infernal_Ram
    integer index = 0
    gg_trg_Infernal_Ram = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Infernal_Ram, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Infernal_Ram, Condition(function Trig_Infernal_Ram_Conditions))
    TriggerAddAction(gg_trg_Infernal_Ram, function Trig_Infernal_Ram_Actions)
endfunction
