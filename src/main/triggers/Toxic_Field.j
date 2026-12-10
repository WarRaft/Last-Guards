trigger gg_trg_Toxic_Field = null

function Trig_Toxic_Field_Move_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit orb
    effect ef
    real damage = LoadReal(udg_hash, h, 3)
    integer armor = LoadInteger(udg_hash, h, 4)
    integer wait = LoadInteger(udg_hash, h, 5)
    unit caster = LoadUnitHandle(udg_hash, h, 7)
    group gdamage = LoadGroupHandle(udg_hash, h, 8)
    real x = LoadReal(udg_hash, h, 9)
    real y = LoadReal(udg_hash, h, $A)
    player p = GetOwningPlayer(caster)
    group g = CreateGroup()
    group g2 = CreateGroup()
    group g3 = CreateGroup()
    unit Picked
    unit dammi
    if wait > 0 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 5, wait)
        GroupAddGroup(gdamage, g3)
        GroupEnumUnitsInRange(g, x, y, 325., null)
        if wait == 4 then
            orb = LoadUnitHandle(udg_hash, h, 1)
            ef = LoadEffectHandle(udg_hash, h, 2)
            KillUnit(orb)
            DestroyEffect(ef)
            orb = CreateUnit(p, 'h00U', x, y, GetRandomReal(.0, 360.))
            ef = AddSpecialEffectTarget("Effects\\ToxicField.mdx", orb, "origin")
            SaveUnitHandle(udg_hash, h, 1, orb)
            SaveEffectHandle(udg_hash, h, 2, ef)
        endif
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                dammi = CreateUnit(p, 'h00U', x, y, .0)
                UnitApplyTimedLife(dammi, 'BTLF', 1.)
                UnitAddAbility(dammi, 'A0QE')
                IssueTargetOrderById(dammi, $D006B, Picked)
                dammi = null
                GroupAddUnit(g2, Picked)
                UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        loop
            Picked = FirstOfGroup(g3)
            exitwhen Picked == null
            if IsUnitInGroup(Picked, g2) == false then
                SetArmorAbilityLevel(Picked, armor)
                GroupRemoveUnit(gdamage, Picked)
            endif
            GroupRemoveUnit(g3, Picked)
        endloop
        loop
            Picked = FirstOfGroup(g2)
            exitwhen Picked == null
            if IsUnitInGroup(Picked, gdamage) == false then
                SetArmorAbilityLevel(Picked, -armor)
                GroupAddUnit(gdamage, Picked)
            endif
            GroupRemoveUnit(g2, Picked)
        endloop
        SaveGroupHandle(udg_hash, h, 8, gdamage)
        TimerStart(t, 1., false, function Trig_Toxic_Field_Move_Actions)
    else
        orb = LoadUnitHandle(udg_hash, h, 1)
        ef = LoadEffectHandle(udg_hash, h, 2)
        KillUnit(orb)
        DestroyEffect(ef)
        loop
            Picked = FirstOfGroup(gdamage)
            exitwhen Picked == null
            SetArmorAbilityLevel(Picked, armor)
            GroupRemoveUnit(gdamage, Picked)
        endloop
        GroupClear(gdamage)
        DestroyGroup(gdamage)
        DestroyTimer(t)
        FlushChildHashtable(udg_hash, h)
    endif
    GroupClear(g)
    DestroyGroup(g)
    GroupClear(g2)
    DestroyGroup(g2)
    GroupClear(g3)
    DestroyGroup(g3)
endfunction

function Trig_Toxic_Field_Actions
    unit caster = GetSpellAbilityUnit()
    location loc = GetSpellTargetLoc()
    real xt = GetLocationX(loc)
    real yt = GetLocationY(loc)
    integer lvl = GetUnitAbilityLevel(caster, 'A0QD')
    integer wait = 8
    real damage = (-20. + 60. * lvl + GetUnitState(caster, UNIT_STATE_MAX_LIFE) * .03 * lvl) / wait
    integer armor = 2 + 3 * lvl
    player p = GetOwningPlayer(caster)
    unit orb = CreateUnit(p, 'h00U', xt, yt, GetRandomReal(.0, 360.))
    effect ef = AddSpecialEffectTarget("Effects\\ToxicField.mdx", orb, "origin")
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    group g = CreateGroup()
    SaveUnitHandle(udg_hash, h, 1, orb)
    SaveEffectHandle(udg_hash, h, 2, ef)
    SaveReal(udg_hash, h, 3, damage)
    SaveInteger(udg_hash, h, 4, armor)
    SaveInteger(udg_hash, h, 5, wait)
    SaveUnitHandle(udg_hash, h, 7, caster)
    SaveGroupHandle(udg_hash, h, 8, g)
    SaveReal(udg_hash, h, 9, xt)
    SaveReal(udg_hash, h, $A, yt)
    TimerStart(t, .0, false, function Trig_Toxic_Field_Move_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Toxic_Field_Conditions returns boolean
    return GetSpellAbilityId() == 'A0QD'
endfunction

function InitTrig_Toxic_Field
    integer index = 0
    gg_trg_Toxic_Field = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Toxic_Field, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Toxic_Field, Condition(function Trig_Toxic_Field_Conditions))
    TriggerAddAction(gg_trg_Toxic_Field, function Trig_Toxic_Field_Actions)
endfunction
