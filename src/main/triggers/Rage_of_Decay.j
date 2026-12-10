trigger gg_trg_Rage_of_Decay = null

function Trig_Rage_of_Decay_ent_attack_base_Actions
    timer tsp = GetExpiredTimer()
    integer hsp = GetHandleId(tsp)
    unit ent = LoadUnitHandle(udg_hash, hsp, 1)
    if ent != null then
        SetUnitAnimation(ent, "Stand")
        PauseUnit(ent, false)
        IssuePointOrderById(ent, $D000F, GetRectCenterX(gg_rct_cast_magi), GetRectCenterY(gg_rct_cast_magi))
    endif
    FlushChildHashtable(udg_hash, hsp)
    DestroyTimer(tsp)
endfunction

function Trig_Rage_of_Decay_periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    player p = GetOwningPlayer(caster)
    real x = LoadReal(udg_hash, h, 2)
    real y = LoadReal(udg_hash, h, 3)
    integer order = GetUnitCurrentOrder(caster)
    unit dammi
    group g
    unit Picked
    real rx = 0
    real ry = 0
    unit ent
    integer entid = 0
    integer random = GetRandomInt(1, $F)
    integer efrandom = GetRandomInt(2, 4)
    integer orderId
    timer tsp
    integer hsp
    orderId = $D0278
    if orderId == 0 then
        orderId = UnitId("channel")
    endif
    if order == orderId then
        rx = GetRandomReal(x - 425., x + 425.)
        ry = GetRandomReal(y - 425., y + 425.)
        g = CreateGroup()
        GroupEnumUnitsInRange(g, rx, ry, 125., null)
        if random <= 8 then
            entid = 'u009'
        endif
        if random >= 9 and random <= $D then
            entid = 'u00B'
        endif
        if random >= $E then
            entid = 'u00A'
        endif
        ent = CreateUnit(p, entid, rx, ry, GetRandomReal(.0, 360.))
        DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\NightElf\\EntBirthTarget\\EntBirthTarget.mdl", ent, "chest"))
        DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIil\\AIilTarget.mdl", ent, "chest"))
        PauseUnit(ent, true)
        SetUnitAnimation(ent, "Attack Spell")
        tsp = CreateTimer()
        hsp = GetHandleId(tsp)
        SaveUnitHandle(udg_hash, hsp, 1, ent)
        TimerStart(tsp, 1.6, false, function Trig_Rage_of_Decay_ent_attack_base_Actions)
        loop
            exitwhen efrandom < 0
            DestroyEffect(AddSpecialEffect("Abilities\\Spells\\NightElf\\EntanglingRoots\\EntanglingRootsTarget.mdl", GetRandomReal(rx - GetRandomReal(20., 125.), rx + GetRandomReal(20., 125.)), GetRandomReal(ry - GetRandomReal(20., 125.), ry + GetRandomReal(20., 125.))))
            efrandom = efrandom - 1
        endloop
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                UnitDamageTarget(caster, Picked, 150., false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\GreenDragonMissile\\GreenDragonMissile.mdl", Picked, "chest"))
                DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Items\\AIil\\AIilTarget.mdl", Picked, "chest"))
                dammi = CreateUnit(p, 'h00U', GetUnitX(Picked), GetUnitY(Picked), .0)
                UnitApplyTimedLife(dammi, 'BTLF', 2.)
                UnitAddAbility(dammi, 'A08Z')
                IssueTargetOrderById(dammi, $D00CB, Picked)
                dammi = null
            endif
            GroupRemoveUnit(g, Picked)
        endloop
    else
        SetUnitTimeScale(caster, 1.)
        DestroyEffect(AddSpecialEffect("Objects\\Spawnmodels\\NightElf\\NECancelDeath\\NECancelDeath.mdl", x, y))
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_Rage_of_Decay_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    SetUnitTimeScale(caster, 3.)
    DestroyEffect(AddSpecialEffect("Objects\\Spawnmodels\\NightElf\\NECancelDeath\\NECancelDeath.mdl", GetUnitX(caster), GetUnitY(caster)))
    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\NightElf\\Tranquility\\Tranquility.mdl", caster, "chest"))
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveReal(udg_hash, h, 2, x)
    SaveReal(udg_hash, h, 3, y)
    TimerStart(t, .3, true, function Trig_Rage_of_Decay_periodic_Actions)
endfunction

function Trig_Rage_of_Decay_Conditions returns boolean
    return GetSpellAbilityId() == 'A091'
endfunction

function InitTrig_Rage_of_Decay
    integer index = 0
    gg_trg_Rage_of_Decay = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Rage_of_Decay, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Rage_of_Decay, Condition(function Trig_Rage_of_Decay_Conditions))
    TriggerAddAction(gg_trg_Rage_of_Decay, function Trig_Rage_of_Decay_Actions)
endfunction
