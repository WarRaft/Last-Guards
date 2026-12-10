trigger gg_trg_Electric_Field = null

function Trig_Electric_Field_periodic_lightning_move_Actions
    timer tl = GetExpiredTimer()
    integer hl = GetHandleId(tl)
    integer check = LoadInteger(udg_hash, hl, 20)
    unit caster = LoadUnitHandle(udg_hash, hl, 21)
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    location loccasterz = GetUnitLoc(caster)
    location locz
    lightning array l
    unit array target
    integer lop = 0
    integer count = LoadInteger(udg_hash, hl, 22)
    if check < $F then
        check = check + 1
        SaveInteger(udg_hash, hl, 20, check)
        loop
            exitwhen lop + 1 > count
            l[lop] = LoadLightningHandle(udg_hash, hl, lop)
            target[lop] = LoadUnitHandle(udg_hash, hl, lop + $A)
            if GetUnitState(target[lop], UNIT_STATE_LIFE) > .405 and target[lop] != null then
                locz = GetUnitLoc(target[lop])
                MoveLightningEx(l[lop], true, x, y, GetUnitFlyHeight(caster) + 215. + GetLocationZ(loccasterz), GetUnitX(target[lop]), GetUnitY(target[lop]), GetUnitFlyHeight(target[lop]) + 25. + GetLocationZ(locz))
                RemoveLocation(locz)
                locz = null
            endif
            l[lop] = null
            target[lop] = null
            lop = lop + 1
        endloop
    else
        lop = 0
        loop
            exitwhen lop > count
            l[lop] = LoadLightningHandle(udg_hash, hl, lop)
            DestroyLightning(l[lop])
            l[lop] = null
            lop = lop + 1
        endloop
        FlushChildHashtable(udg_hash, hl)
        DestroyTimer(tl)
    endif
    RemoveLocation(loccasterz)
endfunction

function Trig_Electric_Field_periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    integer lvl = GetUnitAbilityLevel(caster, 'A07Q')
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    group g
    group grup
    unit Picked
    integer lop = 0
    unit target
    lightning array l
    location loccasterz
    location locz
    timer tl
    integer hl
    integer check = 0
    real damage
    integer count = 0
    if GetUnitState(caster, UNIT_STATE_LIFE) > .405 then
        damage = 10. + lvl * $F + GetRandomReal(.0, lvl * 10.)
        tl = CreateTimer()
        hl = GetHandleId(tl)
        loccasterz = GetUnitLoc(caster)
        g = CreateGroup()
        grup = CreateGroup()
        GroupEnumUnitsInRange(g, x, y, 500., null)
        DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\FarseerMissile\\FarseerMissile.mdl", caster, "overhead"))
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, GetOwningPlayer(caster)) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                GroupAddUnit(grup, Picked)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        RandomUnitFromGroup(1 + lvl, grup)
        GroupAddGroup(udg_GroupRandomUnitFromGroup, g)
        loop
            target = FirstOfGroup(g)
            exitwhen lop > lvl + 1 or target == null
            count = count + 1
            locz = GetUnitLoc(target)
            l[lop] = AddLightningEx("CLPB", true, x, y, GetUnitFlyHeight(caster) + 215. + GetLocationZ(loccasterz), GetUnitX(target), GetUnitY(target), GetUnitFlyHeight(target) + 25. + GetLocationZ(locz))
            SaveLightningHandle(udg_hash, hl, lop, l[lop])
            SaveUnitHandle(udg_hash, hl, lop + $A, target)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\FarseerMissile\\FarseerMissile.mdl", target, "chest"))
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIlb\\AIlbSpecialArt.mdl", target, "chest"))
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\Bolt\\BoltImpact.mdl", target, "origin"))
            UnitDamageTarget(caster, target, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
            GroupRemoveUnit(g, target)
            RemoveLocation(locz)
            locz = null
            l[lop] = null
            target = null
            lop = lop + 1
        endloop
        SaveInteger(udg_hash, hl, 20, check)
        SaveUnitHandle(udg_hash, hl, 21, caster)
        SaveInteger(udg_hash, hl, 22, count)
        TimerStart(tl, .04, true, function Trig_Electric_Field_periodic_lightning_move_Actions)
        RemoveLocation(loccasterz)
        GroupClear(g)
        DestroyGroup(g)
        GroupClear(grup)
        DestroyGroup(grup)
    endif
endfunction

function Trig_Learn_Skill_Electric_Field_Actions
    unit caster = GetLearningUnit()
    integer lvl = GetUnitAbilityLevel(caster, 'A07Q')
    timer t
    integer h
    if lvl == 1 then
        t = CreateTimer()
        h = GetHandleId(t)
        SaveTimerHandle(udg_hash, GetHandleId(caster), $B, t)
    endif
    t = LoadTimerHandle(udg_hash, GetHandleId(caster), $B)
    SaveUnitHandle(udg_hash, h, 1, caster)
    TimerStart(t, 4. - .25 * lvl, true, function Trig_Electric_Field_periodic_Actions)
endfunction

function Trig_Learn_Skill_Electric_Field_Conditions returns boolean
    return GetLearnedSkill() == 'A07Q' and GetUnitTypeId(GetLearningUnit()) != 'h00U'
endfunction

function InitTrig_Electric_Field
    integer index = 0
    gg_trg_Electric_Field = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Electric_Field, Player(index), EVENT_PLAYER_HERO_SKILL, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Electric_Field, Condition(function Trig_Learn_Skill_Electric_Field_Conditions))
    TriggerAddAction(gg_trg_Electric_Field, function Trig_Learn_Skill_Electric_Field_Actions)
endfunction
