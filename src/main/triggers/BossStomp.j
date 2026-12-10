trigger gg_trg_BossStomp = null

function Trig_BossStomp_Remove_DisArmor_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    group gdamage = LoadGroupHandle(udg_hash, h, 1)
    unit Picked
    loop
        Picked = FirstOfGroup(gdamage)
        exitwhen Picked == null
        SetArmorAbilityLevel(Picked, 16)
        GroupRemoveUnit(gdamage, Picked)
    endloop
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
    GroupClear(gdamage)
    DestroyGroup(gdamage)
endfunction

function Trig_BossStomp_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    real radius = 400.
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    real damage = 250.
    player p = GetOwningPlayer(caster)
    group g = CreateGroup()
    group gdamage = CreateGroup()
    unit Picked
    real dist
    real angle
    DestroyEffect(AddSpecialEffect("Abilities\\Spells\\Orc\\WarStomp\\WarStompCaster.mdl", x, y))
    GroupEnumUnitsInRange(g, x, y, radius, null)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if GetUnitState(Picked, UNIT_STATE_LIFE) > .405 and IsUnitEnemy(Picked, p) and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
            UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
            StunUnitTimed(Picked, 1.75)
            dist = SquareRoot((GetUnitX(Picked) - x) * (GetUnitX(Picked) - x) + (GetUnitY(Picked) - y) * (GetUnitY(Picked) - y))
            angle = bj_RADTODEG * Atan2(GetUnitY(Picked) - y, GetUnitX(Picked) - x)
            MoveUnit(Picked, (400. - dist) / 400. + .25, 600. - dist, .0, angle, .0, false)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\FireBallMissile\\FireBallMissile.mdl", Picked, "head"))
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\FireBallMissile\\FireBallMissile.mdl", Picked, "origin"))
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\RedDragonBreath\\RedDragonMissile.mdl", Picked, "hand,left"))
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\RedDragonBreath\\RedDragonMissile.mdl", Picked, "hand,right"))
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Other\\Incinerate\\FireLordDeathExplode.mdl", Picked, "chest"))
            SetArmorAbilityLevel(Picked, -16)
            GroupAddUnit(gdamage, Picked)
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    SaveGroupHandle(udg_hash, h, 1, gdamage)
    TimerStart(t, 12., false, function Trig_BossStomp_Remove_DisArmor_Actions)
    GroupClear(g)
    DestroyGroup(g)
endfunction

function Trig_BossStomp_Conditions returns boolean
    return GetSpellAbilityId() == 'A0HS'
endfunction

function InitTrig_BossStomp
    integer index = 0
    gg_trg_BossStomp = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_BossStomp, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_BossStomp, Condition(function Trig_BossStomp_Conditions))
    TriggerAddAction(gg_trg_BossStomp, function Trig_BossStomp_Actions)
endfunction
