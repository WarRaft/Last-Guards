trigger gg_trg_Poison_Bomb = null

function Trig_Poison_Bomb_MOVE_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    unit target = LoadUnitHandle(udg_hash, h, 8)
    real xload = LoadReal(udg_hash, h, 16)
    real yload = LoadReal(udg_hash, h, 17)
    integer count = LoadInteger(udg_hash, h, 5)
    unit orb = LoadUnitHandle(udg_hash, h, 6)
    unit target2
    real stuntime
    effect ef
    real x = GetUnitX(orb)
    real y = GetUnitY(orb)
    real xt
    real yt
    real xorb
    real yorb
    real angle
    real dist
    player p
    group g
    group grup
    unit Picked
    boolean remove = false
    boolean reselect = false
    unit orb2
    group gg
    effect ef2
    if GetUnitState(target, UNIT_STATE_LIFE) > .405 then
        xt = GetUnitX(target)
        yt = GetUnitY(target)
    else
        xt = xload
        yt = yload
    endif
    angle = bj_RADTODEG * Atan2(yt - y, xt - x)
    xorb = x + 17. * Cos(angle * bj_DEGTORAD)
    yorb = y + 17. * Sin(angle * bj_DEGTORAD)
    SetUnitPosition(orb, xorb, yorb)
    dist = SquareRoot((xt - xorb) * (xt - xorb) + (yt - yorb) * (yt - yorb))
    SetUnitFacing(orb, angle)
    if dist < 21. then
        SetUnitPosition(orb, xt, yt)
        p = GetOwningPlayer(caster)
        stuntime = LoadReal(udg_hash, h, 2)
        gg = CreateGroup()
        GroupEnumUnitsInRange(gg, xt, yt, 150., null)
        loop
            Picked = FirstOfGroup(gg)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, p) and GetUnitState(target, UNIT_STATE_LIFE) > .0 and IsUnitType(target, UNIT_TYPE_STRUCTURE) == false and IsUnitType(target, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(target) != 'h00U' then
                StunUnitTimed(Picked, stuntime)
            endif
            GroupRemoveUnit(gg, Picked)
        endloop
        count = count - 1
        SaveInteger(udg_hash, h, 5, count)
        reselect = true
        p = null
    endif
    if reselect then
        g = CreateGroup()
        grup = CreateGroup()
        p = GetOwningPlayer(caster)
        GroupEnumUnitsInRange(g, xt, yt, 500., null)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                GroupAddUnit(grup, Picked)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        RandomUnitFromGroup(1, grup)
        GroupAddGroup(udg_GroupRandomUnitFromGroup, g)
        target2 = FirstOfGroup(udg_GroupRandomUnitFromGroup)
        if target2 != null then
            DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Other\\AcidBomb\\BottleMissile.mdl", xt, yt))
            x = GetUnitX(orb)
            y = GetUnitY(orb)
            xt = GetUnitX(target2)
            yt = GetUnitY(target2)
            dist = SquareRoot((xt - x) * (xt - x) + (yt - y) * (yt - y))
            angle = bj_RADTODEG * Atan2(yt - y, xt - x)
            p = GetOwningPlayer(caster)
            ef = LoadEffectHandle(udg_hash, h, 7)
            DestroyEffect(ef)
            ef = null
            RemoveUnit(orb)
            orb2 = CreateUnit(p, 'h00U', x, y, angle)
            ef2 = AddSpecialEffectTarget("Abilities\\Spells\\Other\\AcidBomb\\BottleMissile.mdl", orb2, "chest")
            SetUnitScale(orb2, 1.5, 1.5, 1.5)
            SaveUnitHandle(udg_hash, h, 6, orb2)
            SaveEffectHandle(udg_hash, h, 7, ef2)
            SaveUnitHandle(udg_hash, h, 8, target2)
            SaveReal(udg_hash, h, 9, dist / 3)
            SaveReal(udg_hash, h, 16, xt)
            SaveReal(udg_hash, h, 17, yt)
        else
            remove = true
        endif
        GroupClear(g)
        DestroyGroup(g)
        g = null
        GroupClear(grup)
        DestroyGroup(grup)
    endif
    if count <= 0 then
        remove = true
    endif
    if remove then
        KillUnit(orb)
        ef = LoadEffectHandle(udg_hash, h, 7)
        DestroyEffect(ef)
        GroupClear(g)
        DestroyGroup(g)
        DestroyTimer(t)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_Poison_Bomb_Actions
    unit caster = GetSpellAbilityUnit()
    player p = GetOwningPlayer(caster)
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    unit target = GetSpellTargetUnit()
    location loc
    real xt
    real yt
    real angle
    integer lvl = GetUnitAbilityLevel(caster, 'A0QF')
    real stuntime = 4.
    integer count = 2 + lvl * 2
    unit orb = CreateUnit(p, 'h00U', x, y, .0)
    effect ef = AddSpecialEffectTarget("Abilities\\Spells\\Other\\AcidBomb\\BottleMissile.mdl", orb, "chest")
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    SetUnitScale(orb, 1.5, 1.5, 1.5)
    if target == null then
        loc = GetSpellTargetLoc()
        xt = GetLocationX(loc)
        yt = GetLocationY(loc)
    else
        xt = GetUnitX(target)
        yt = GetUnitY(target)
    endif
    angle = bj_RADTODEG * Atan2(yt - y, xt - x)
    SetUnitX(orb, x + 30. * Cos(angle * bj_DEGTORAD))
    SetUnitY(orb, y + 30. * Sin(angle * bj_DEGTORAD))
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveReal(udg_hash, h, 2, stuntime)
    SaveInteger(udg_hash, h, 5, count)
    SaveUnitHandle(udg_hash, h, 6, orb)
    SaveEffectHandle(udg_hash, h, 7, ef)
    SaveUnitHandle(udg_hash, h, 8, target)
    SaveReal(udg_hash, h, 16, xt)
    SaveReal(udg_hash, h, 17, yt)
    TimerStart(t, .03, true, function Trig_Poison_Bomb_MOVE_Actions)
endfunction

function Trig_Poison_Bomb_Conditions returns boolean
    return GetSpellAbilityId() == 'A0QF'
endfunction

function InitTrig_Poison_Bomb
    integer index = 0
    gg_trg_Poison_Bomb = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Poison_Bomb, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Poison_Bomb, Condition(function Trig_Poison_Bomb_Conditions))
    TriggerAddAction(gg_trg_Poison_Bomb, function Trig_Poison_Bomb_Actions)
endfunction
