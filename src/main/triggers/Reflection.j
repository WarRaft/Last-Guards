trigger gg_trg_Reflection = null

function Trig_Reflection_perodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    rect r = LoadRectHandle(udg_hash, h, 2)
    real x = GetRectCenterX(r)
    real y = GetRectCenterY(r)
    real tx
    real ty
    integer wait = LoadInteger(udg_hash, h, 3)
    real damage = LoadReal(udg_hash, h, 4)
    player p = GetOwningPlayer(caster)
    integer order = GetUnitCurrentOrder(caster)
    group g = CreateGroup()
    group gdamage = CreateGroup()
    unit Picked
    unit dammi
    unit dammi2
    unit target
    integer orderId
    orderId = $D0278
    if orderId == 0 then
        orderId = UnitId("channel")
    endif
    if order == orderId and wait > 0 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 3, wait)
        GroupEnumUnitsInRect(g, r, null)
        DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\DeathPact\\DeathPactTarget.mdl", caster, "chest"))
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, p) and GetPlayerId(GetOwningPlayer(Picked)) != $D and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                GroupAddUnit(gdamage, Picked)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
        Picked = null
        GroupClear(g)
        RandomUnitFromGroup(1, gdamage)
        GroupAddGroup(udg_GroupRandomUnitFromGroup, g)
        target = FirstOfGroup(g)
        tx = GetUnitX(target)
        ty = GetUnitY(target)
        dammi2 = CreateUnit(p, 'h00U', x, y, .0)
        UnitApplyTimedLife(dammi2, 'BTLF', 1.)
        UnitAddAbility(dammi2, 'A0F4')
        SetUnitAbilityLevel(dammi2, 'A0F4', GetUnitAbilityLevel(caster, 'A0F6'))
        IssueTargetOrderById(dammi2, $D006B, target)
        dammi = CreateUnit(p, 'h00U', x, y, .0)
        SaveUnitHandle(udg_hash, GetHandleId(dammi), 2, target)
        SaveBoolean(udg_hash, GetHandleId(dammi), 3, true)
        UnitApplyTimedLife(dammi, 'BTLF', 1.)
        UnitAddAbility(dammi, 'A0AY')
        SetUnitAbilityLevel(dammi, 'A0AY', 1 + GetUnitAbilityLevel(caster, 'A0F2'))
        IssueTargetOrderById(dammi, $D0132, caster)
        GroupClear(gdamage)
        GroupEnumUnitsInRange(gdamage, tx, ty, 150., null)
        DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\DeathPact\\DeathPactCaster.mdl", target, "origin"))
        loop
            Picked = FirstOfGroup(gdamage)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Undead\\DeathandDecay\\DeathandDecayDamage.mdl", Picked, "origin"))
            endif
            GroupRemoveUnit(gdamage, Picked)
        endloop
    else
        SetUnitVertexColor(caster, $FF, $FF, $FF, $FF)
        RemoveRect(r)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
        RemoveUnit(LoadUnitHandle(udg_hash, GetHandleId(caster), 'u'))
    endif
    GroupClear(g)
    DestroyGroup(g)
    GroupClear(gdamage)
    DestroyGroup(gdamage)
endfunction

function Trig_Reflection_Actions
    unit caster = GetSpellAbilityUnit()
    integer lvl = GetUnitAbilityLevel(caster, 'A0F6')
    integer wait = lvl + 2
    location loc = GetSpellTargetLoc()
    real x = GetLocationX(loc)
    real y = GetLocationY(loc)
    rect r = Rect(x - 350., y - 350., x + 350., y + 350.)
    real damage = $A + 5 * lvl + (.1 + .05 * lvl) * GetHeroAgi(caster, true)
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveRectHandle(udg_hash, h, 2, r)
    SaveInteger(udg_hash, h, 3, wait)
    SaveReal(udg_hash, h, 4, damage)
    AddProgressBar(caster, 215. + 1.5 * lvl, .9 + .1 * lvl, .3 * wait, false, true, 'u', $B4, $96, $AF)
    SetUnitVertexColor(caster, $C8, $C8, $C8, 'd')
    TimerStart(t, .3, true, function Trig_Reflection_perodic_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Reflection_Conditions returns boolean
    return GetSpellAbilityId() == 'A0F6'
endfunction

function InitTrig_Reflection
    integer index = 0
    gg_trg_Reflection = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Reflection, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Reflection, Condition(function Trig_Reflection_Conditions))
    TriggerAddAction(gg_trg_Reflection, function Trig_Reflection_Actions)
endfunction
