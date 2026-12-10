trigger gg_trg_Kara_Justice = null

function Trig_Kara_Justice_perodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    group gdamage = LoadGroupHandle(udg_hash, h, 2)
    group gdamage2 = LoadGroupHandle(udg_hash, h, 3)
    real damage = LoadReal(udg_hash, h, 4)
    real angle = LoadReal(udg_hash, h, 5)
    unit Picked
    RandomUnitFromGroup(1, gdamage)
    Picked = FirstOfGroup(udg_GroupRandomUnitFromGroup)
    if Picked != null then
        GroupRemoveUnit(gdamage2, Picked)
    endif
    gdamage = CreateGroup()
    GroupToGroup(gdamage2, gdamage)
    SaveGroupHandle(udg_hash, h, 2, gdamage)
    SaveGroupHandle(udg_hash, h, 3, gdamage2)
    if Picked != null then
        PlaySoundBJ(gg_snd_WardenAttackEffort1)
        DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\SentinelMissile\\SentinelMissile.mdl", Picked, "chest"))
        DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\SentinelMissile\\SentinelMissile.mdl", Picked, "origin"))
        DestroyEffect(AddSpecialEffectTarget("Abilities\\Weapons\\SentinelMissile\\SentinelMissile.mdl", Picked, "head"))
        DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Critters\\Albatross\\CritterBloodAlbatross.mdl", Picked, "origin"))
        DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\BloodElfSpellThiefBlood.mdl", Picked, "chest"))
        SetUnitPosition(caster, GetUnitX(Picked) - 50. * Cos(angle * bj_DEGTORAD), GetUnitY(Picked) - 50. * Sin(angle * bj_DEGTORAD))
        SetUnitAnimation(caster, "stop")
        SetUnitAnimation(caster, "attack")
        if GetRandomInt(1, 'd') <= $A + 5 * GetUnitAbilityLevel(caster, 'A0P3') and GetUnitAbilityLevel(caster, 'A0P3') > 0 then
            UnitDamageTarget(caster, Picked, 2 * damage, false, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
            CreateTexttag(udg_ColorString[1] + I2S(R2I(2 * damage)) + "!|r", .022, $FF, GetUnitX(Picked) - 18., GetUnitY(Picked) + 15., .0, .0, .035, 3.5)
        else
            UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_MELEE, DAMAGE_TYPE_NORMAL, WEAPON_TYPE_WHOKNOWS)
        endif
    else
        SetUnitVertexColor(caster, $FF, $FF, $FF, $FF)
        SetUnitTimeScale(caster, 1.)
        SetUnitInvulnerable(caster, false)
        SetUnitPosition(caster, LoadReal(udg_hash, h, 6), LoadReal(udg_hash, h, 7))
        GroupClear(gdamage)
        DestroyGroup(gdamage)
        GroupClear(gdamage2)
        DestroyGroup(gdamage2)
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
endfunction

function Trig_Kara_Justice_Actions
    unit caster = GetSpellAbilityUnit()
    player p = GetOwningPlayer(caster)
    integer lvl = GetUnitAbilityLevel(caster, 'A0P5')
    location loc = GetSpellTargetLoc()
    real x = GetLocationX(loc)
    real y = GetLocationY(loc)
    real damage = 75 * lvl + (.25 + .75 * lvl) * GetHeroAgi(caster, true)
    group g = CreateGroup()
    group gdamage = CreateGroup()
    group gdamage2 = CreateGroup()
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    unit Picked
    real angle = bj_RADTODEG * Atan2(y - GetUnitY(caster), x - GetUnitX(caster))
    GroupEnumUnitsInRange(g, x, y, 500., null)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if IsUnitEnemy(Picked, p) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false and GetUnitTypeId(Picked) != 'h00U' then
            GroupAddUnit(gdamage, Picked)
            GroupAddUnit(gdamage2, Picked)
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveGroupHandle(udg_hash, h, 2, gdamage)
    SaveGroupHandle(udg_hash, h, 3, gdamage2)
    SaveReal(udg_hash, h, 4, damage)
    SaveReal(udg_hash, h, 5, angle)
    SaveReal(udg_hash, h, 6, GetUnitX(caster))
    SaveReal(udg_hash, h, 7, GetUnitY(caster))
    SetUnitVertexColor(caster, $FF, $FF, $FF, 'd')
    SetUnitTimeScale(caster, 4.)
    SetUnitInvulnerable(caster, true)
    UnitPeriodicPostionMove(caster, .03, .2 * CountUnitsInGroup(gdamage))
    TimerStart(t, .2, true, function Trig_Kara_Justice_perodic_Actions)
    RemoveLocation(loc)
endfunction

function Trig_Kara_Justice_Conditions returns boolean
    return GetSpellAbilityId() == 'A0P5'
endfunction

function InitTrig_Kara_Justice
    integer index = 0
    gg_trg_Kara_Justice = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Kara_Justice, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Kara_Justice, Condition(function Trig_Kara_Justice_Conditions))
    TriggerAddAction(gg_trg_Kara_Justice, function Trig_Kara_Justice_Actions)
endfunction
