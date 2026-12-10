trigger gg_trg_Whirlwind = null

function Trig_Whirlwind_Periodic_Damage_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    real damage = LoadReal(udg_hash, h, 2)
    integer wait = LoadInteger(udg_hash, h, 3)
    real xc = GetUnitX(caster)
    real yc = GetUnitY(caster)
    group g = CreateGroup()
    player p = GetOwningPlayer(caster)
    unit Picked
    effect ef
    if wait > 0 and GetUnitState(caster, UNIT_STATE_LIFE) > .405 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 3, wait)
        GroupEnumUnitsInRange(g, xc, yc, 200., null)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and IsUnitEnemy(Picked, p) and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
                if wait - wait / $A * $A == 0 then
                    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Other\\Stampede\\StampedeMissileDeath.mdl", Picked, "chest"))
                endif
                UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
    else
        ef = LoadEffectHandle(udg_hash, h, 4)
        DestroyEffect(ef)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_Whirlwind_Actions
    unit caster = GetSpellAbilityUnit()
    integer wait = 80
    integer lvl = GetUnitAbilityLevel(caster, 'A0FH')
    real damage = (20 * lvl + (-.4 + .4 * lvl) * GetHeroAgi(caster, true)) / 20.
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    effect ef = AddSpecialEffectTarget("Abilities\\Weapons\\PhoenixMissile\\Phoenix_Missile_mini.mdl", caster, "weapon")
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveReal(udg_hash, h, 2, damage)
    SaveInteger(udg_hash, h, 3, wait)
    SaveEffectHandle(udg_hash, h, 4, ef)
    TimerStart(t, .05, true, function Trig_Whirlwind_Periodic_Damage_Actions)
endfunction

function Trig_Whirlwind_Conditions returns boolean
    return GetSpellAbilityId() == 'A0FH'
endfunction

function InitTrig_Whirlwind
    integer index = 0
    gg_trg_Whirlwind = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Whirlwind, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Whirlwind, Condition(function Trig_Whirlwind_Conditions))
    TriggerAddAction(gg_trg_Whirlwind, function Trig_Whirlwind_Actions)
endfunction
