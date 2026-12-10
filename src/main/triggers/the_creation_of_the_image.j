trigger gg_trg_the_creation_of_the_image = null

function Trig_the_creation_of_the_image_Conditions returns boolean
    return GetSpellAbilityId() == 'A0HG'
endfunction

function timeout17
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit u = LoadUnitHandle(udg_hash, h, 46)
    unit dammi = LoadUnitHandle(udg_hash, h, 47)
    unit dammi2
    real x = LoadReal(udg_hash, h, 44)
    real y = LoadReal(udg_hash, h, 45)
    group g = CreateGroup()
    unit Picked
    DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Demon\\DarkPortal\\DarkPortalTarget.mdl", dammi, "origin"))
    GroupEnumUnitsInRange(g, x, y, 380, null)
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        if IsUnitEnemy(Picked, GetOwningPlayer(u)) and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 and IsUnitType(Picked, UNIT_TYPE_STRUCTURE) == false and IsUnitType(Picked, UNIT_TYPE_MAGIC_IMMUNE) == false then
            UnitDamageTargetBJ(u, Picked, $C8, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_NORMAL)
            DestroyEffect(AddSpecialEffectTarget("Abilities\\Spells\\Other\\Doom\\DoomDeath.mdl", Picked, "origin"))
        else
            if IsUnitAlly(Picked, GetOwningPlayer(u)) and GetUnitTypeId(Picked) == 'n01D' and GetUnitState(Picked, UNIT_STATE_LIFE) > .0 then
                dammi2 = CreateUnit(GetOwningPlayer(u), 'h013', x, y, 0)
                UnitAddAbility(dammi2, 'A0HI')
                UnitApplyTimedLife(dammi2, 'BTLF', 1.)
                IssueTargetOrderById(dammi2, $D0062, Picked)
            endif
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    SetUnitTimeScalePercent(dammi, 'd')
    KillUnit(dammi)
    DestroyGroup(g)
    DestroyTimer(t)
    FlushChildHashtable(udg_hash, h)
endfunction

function Trig_the_creation_of_the_image_Actions
    unit u = GetSpellAbilityUnit()
    location locs = GetSpellTargetLoc()
    real x = GetLocationX(locs)
    real y = GetLocationY(locs)
    unit dammi = CreateUnit(GetOwningPlayer(u), 'n00I', x, y, GetUnitFacing(u))
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    UnitAddAbility(dammi, 'Aloc')
    TimerStart(t, 2.07, false, function timeout17)
    SaveReal(udg_hash, h, 44, x)
    SaveReal(udg_hash, h, 45, y)
    SaveUnitHandle(udg_hash, h, 46, u)
    SaveUnitHandle(udg_hash, h, 47, dammi)
    SetUnitVertexColor(dammi, $FF, $FF, $FF, 90)
    SetUnitTimeScalePercent(dammi, 80)
    PauseUnit(dammi, true)
    UnitApplyTimedLife(dammi, 'BTLF', 1.85)
    SetUnitAnimation(dammi, "Spell Slam")
    RemoveLocation(locs)
endfunction

function InitTrig_the_creation_of_the_image
    gg_trg_the_creation_of_the_image = CreateTrigger()
    TriggerRegisterAnyUnitEventBJ(gg_trg_the_creation_of_the_image, EVENT_PLAYER_UNIT_SPELL_EFFECT)
    TriggerAddCondition(gg_trg_the_creation_of_the_image, Condition(function Trig_the_creation_of_the_image_Conditions))
    TriggerAddAction(gg_trg_the_creation_of_the_image, function Trig_the_creation_of_the_image_Actions)
endfunction
