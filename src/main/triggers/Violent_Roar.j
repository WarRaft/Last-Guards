trigger gg_trg_Violent_Roar = null

function Trig_Violent_Roar_periodic
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    real xc = LoadReal(udg_hash, h, 2)
    real yc = LoadReal(udg_hash, h, 3)
    real damage = LoadReal(udg_hash, h, 4)
    integer wait = LoadInteger(udg_hash, h, 5)
    group g = CreateGroup()
    unit Picked
    unit dammi
    real angle
    real x
    real y
    real dist
    if wait > 0 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 5, wait)
        if wait == $E then
            GroupEnumUnitsInRange(g, xc, yc, 400., null)
            loop
                Picked = FirstOfGroup(g)
                exitwhen Picked == null
                if IsUnitEnemy(Picked, GetOwningPlayer(caster)) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' then
                    dammi = CreateUnit(GetOwningPlayer(caster), 'h00U', GetUnitX(Picked), GetUnitY(Picked), .0)
                    UnitApplyTimedLife(dammi, 'BTLF', 1.)
                    UnitAddAbility(dammi, 'A075')
                    IssueTargetOrderById(dammi, $D00DD, Picked)
                    dammi = null
                endif
                GroupRemoveUnit(g, Picked)
            endloop
            Picked = null
        endif
        GroupEnumUnitsInRange(g, xc, yc, 400., null)
        loop
            Picked = FirstOfGroup(g)
            exitwhen Picked == null
            if IsUnitEnemy(Picked, GetOwningPlayer(caster)) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(Picked) != 'h00U' then
                x = GetUnitX(Picked)
                y = GetUnitY(Picked)
                angle = bj_RADTODEG * Atan2(y - yc, x - xc)
                dist = SquareRoot((x - xc) * (x - xc) + (y - yc) * (y - yc))
                x = GetUnitX(Picked) + (21. - dist / 20.) * Cos(angle * bj_DEGTORAD)
                y = GetUnitY(Picked) + (21. - dist / 20.) * Sin(angle * bj_DEGTORAD)
                if IsTerrainPathable(x, y, PATHING_TYPE_WALKABILITY) == false and GetTerrainCliffLevel(x, y) == GetTerrainCliffLevel(GetUnitX(Picked) - (21. - dist / 20.) * Cos(angle * bj_DEGTORAD), GetUnitY(Picked) - (21. - dist / 20.) * Sin(angle * bj_DEGTORAD)) then
                    SetUnitX(Picked, x)
                    SetUnitY(Picked, y)
                endif
                if wait == $E then
                    DestroyEffect(AddSpecialEffectTarget("Objects\\Spawnmodels\\Human\\HumanBlood\\BloodElfSpellThiefBlood.mdl", Picked, "chest"))
                endif
                UnitDamageTarget(caster, Picked, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
            endif
            GroupRemoveUnit(g, Picked)
        endloop
    else
        FlushChildHashtable(udg_hash, h)
        DestroyTimer(t)
    endif
    DestroyGroup(g)
endfunction

function Trig_Violent_Roar_Actions
    unit caster = GetSpellAbilityUnit()
    real x = GetUnitX(caster)
    real y = GetUnitY(caster)
    integer wait = $F
    real ultalvl = 1. + .2 * I2R(GetUnitAbilityLevel(caster, 'A0AZ'))
    real abilitylvl = 15. + 20. * I2R(GetUnitAbilityLevel(caster, 'A0B0'))
    real udgrage = I2R(udg_DrenorBugaiRage) / 20.
    real herostr = I2R(GetUnitAbilityLevel(caster, 'A0B0')) * (.2 * GetHeroStr(caster, true))
    real damage = ultalvl * (abilitylvl + udgrage + herostr) / wait
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    if udg_DrenorBugaiRage <= '}' * GetUnitAbilityLevel(caster, 'A0B2') + 75 * GetUnitAbilityLevel(caster, 'A0AZ') - 30 then
        udg_DrenorBugaiRage = udg_DrenorBugaiRage + 30
        SetAttackSpeedAbilityLevel(udg_GrorTar, 6)
    endif
    DisableTrigger(gg_trg_Sniatie_Rage)
    TimerStart(udg_GrogTarRageTimer, 4., false, null)
    SaveUnitHandle(udg_hash, h, 1, caster)
    SaveReal(udg_hash, h, 2, x)
    SaveReal(udg_hash, h, 3, y)
    SaveReal(udg_hash, h, 4, damage)
    SaveInteger(udg_hash, h, 5, wait)
    DestroyEffect(AddSpecialEffect("Abilities\\Spells\\NightElf\\BattleRoar\\RoarCaster.mdl", x, y))
    TimerStart(t, .04, true, function Trig_Violent_Roar_periodic)
endfunction

function Trig_Violent_Roar_Conditions returns boolean
    return GetSpellAbilityId() == 'A0B0'
endfunction

function InitTrig_Violent_Roar
    integer index = 0
    gg_trg_Violent_Roar = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Violent_Roar, Player(index), EVENT_PLAYER_UNIT_SPELL_EFFECT, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Violent_Roar, Condition(function Trig_Violent_Roar_Conditions))
    TriggerAddAction(gg_trg_Violent_Roar, function Trig_Violent_Roar_Actions)
endfunction
