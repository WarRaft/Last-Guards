trigger gg_trg_Illusive_Army = null

function Trig_Illusive_Army_Periodic_Damage_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit knight = LoadUnitHandle(udg_hash, h, 1)
    real wait = LoadReal(udg_hash, h, 2)
    real damage
    real stuntime
    unit caster
    group gdamage
    player p
    group g
    unit Picked
    wait = wait - .04
    SaveReal(udg_hash, h, 2, wait)
    if wait > 0 then
        damage = LoadReal(udg_hash, h, 3)
        stuntime = LoadReal(udg_hash, h, 4)
        caster = LoadUnitHandle(udg_hash, h, 5)
        g = CreateGroup()
        p = GetOwningPlayer(caster)
        gdamage = LoadGroupHandle(udg_hash, h, 7)
        GroupEnumUnitsInRange(g, GetUnitX(knight), GetUnitY(knight), 115., null)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, p) and IsUnitInGroup(Picked, gdamage) == false and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                GroupAddUnit(gdamage, Picked)
                DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\HumanBloodKnight.mdl", Picked, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Effects\\DivineRage.mdx", Picked, "origin"))
                StunUnitTimed(Picked, stuntime)
                UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        SaveGroupHandle(udg_hash, h, 7, gdamage)
        DestroyGroup(g)
    else
        DestroyEffect(AddSpecialEffect("Effects\\DivineRage.mdx", GetUnitX(knight), GetUnitY(knight)))
        RemoveUnit(knight)
        gdamage = LoadGroupHandle(udg_hash, h, 7)
        GroupClear(gdamage)
        DestroyGroup(gdamage)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_Illusive_Army_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    integer wait = LoadInteger(udg_hash, h, 2)
    real damage
    real x
    real y
    real angle
    real stuntime
    player p
    unit knight
    real xnew
    real ynew
    real dist
    timer t2
    integer h2
    integer perekluchatel
    integer order = GetUnitCurrentOrder(caster)
    integer orderId
    orderId = $D0278
    if orderId == 0 then
        orderId = UnitId("channel")
    endif
    if wait > 0 and order == orderId then
        wait = wait - 1
        SaveInteger(udg_hash, h, 2, wait)
        damage = LoadReal(udg_hash, h, 3)
        x = LoadReal(udg_hash, h, 4)
        y = LoadReal(udg_hash, h, 5)
        angle = LoadReal(udg_hash, h, 8)
        stuntime = LoadReal(udg_hash, h, 9)
        p = GetOwningPlayer(caster)
        perekluchatel = LoadInteger(udg_hash, h, $A)
        if perekluchatel > 0 then
            perekluchatel = -1
            SaveInteger(udg_hash, h, $A, perekluchatel)
        else
            perekluchatel = 1
            SaveInteger(udg_hash, h, $A, perekluchatel)
        endif
        dist = perekluchatel * 150. + GetRandomReal(-200., 200.)
        xnew = x - 200. * Cos(angle * bj_DEGTORAD)
        ynew = y - 200. * Sin(angle * bj_DEGTORAD)
        xnew = xnew + dist * Cos((angle + 90.) * bj_DEGTORAD)
        ynew = ynew + dist * Sin((angle + 90.) * bj_DEGTORAD)
        DestroyEffect(AddSpecialEffect("Effects\\DivineRage.mdx", xnew, ynew))
        knight = CreateUnit(p, 'h00P', xnew, ynew, angle)
        SetUnitVertexColor(knight, $FF, $FF, $E1, 75)
        SetUnitColor(knight, PLAYER_COLOR_YELLOW)
        SetUnitAnimationByIndex(knight, 0)
        MoveUnit(knight, 2., 450., .0, angle, .0, true)
        t2 = CreateTimer()
        h2 = GetHandleId(t2)
        SaveUnitHandle(udg_hash, h2, 1, knight)
        SaveReal(udg_hash, h2, 2, 2.01)
        SaveReal(udg_hash, h2, 3, damage)
        SaveReal(udg_hash, h2, 4, stuntime)
        SaveUnitHandle(udg_hash, h2, 5, caster)
        SaveGroupHandle(udg_hash, h2, 7, CreateGroup())
        TimerStart(t2, .04, true, function Trig_Illusive_Army_Periodic_Damage_Actions)
    else
        RemoveUnit(LoadUnitHandle(udg_hash, GetHandleId(caster), 'u'))
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_Illusive_Army_Actions
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    unit caster = GetSpellAbilityUnit()
    integer lvl = GetUnitAbilityLevel(caster, 'A0PA')
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    real tx
    real ty
    real stuntime = 1. + .5 * lvl
    real damage = 75. * lvl
    integer count = 5 + 5 * lvl
    unit target = GetSpellTargetUnit()
    real angle
    location loc
    if target == null then
        loc = GetSpellTargetLoc()
        tx = GetLocationX(loc)
        ty = GetLocationY(loc)
    else
        tx = GetUnitX(target)
        ty = GetUnitY(target)
    endif
    angle = bj_RADTODEG * Atan2(ty - y, tx - x)
    AddProgressBar(caster, 195. + 20. * lvl, 1. + .15 * lvl, count * .4, false, true, 'u', $FF, $E1, 80)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveInteger(udg_hash, h, 2, count)
    SaveReal(udg_hash, h, 3, damage)
    SaveReal(udg_hash, h, 4, x)
    SaveReal(udg_hash, h, 5, y)
    SaveReal(udg_hash, h, 8, angle)
    SaveReal(udg_hash, h, 9, stuntime)
    SaveInteger(udg_hash, h, $A, 1)
    TimerStart(t, .4, true, function Trig_Illusive_Army_Periodic_Actions)
endfunction

function Trig_Illusive_Army_Conditions returns boolean
    return GetSpellAbilityId() == 'A0PA'
endfunction

function InitTrig_Illusive_Army
    integer index = 0
    gg_trg_Illusive_Army = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Illusive_Army, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Illusive_Army, Condition(function Trig_Illusive_Army_Conditions))
    TriggerAddAction(gg_trg_Illusive_Army, function Trig_Illusive_Army_Actions)
endfunction
