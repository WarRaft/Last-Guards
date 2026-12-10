trigger gg_trg_Sorcerers_Talisman = null

function Trig_Sorcerers_Talisman_Periodic_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit caster = LoadUnitHandle(udg_hash, h, 1)
    unit target = LoadUnitHandle(udg_hash, h, 2)
    effect ef
    boolean ally = LoadBoolean(udg_hash, h, 4)
    real heal = LoadReal(udg_hash, h, 5)
    real damage = LoadReal(udg_hash, h, 6)
    integer wait = LoadInteger(udg_hash, h, 7)
    if wait > 0 then
        wait = wait - 1
        SaveInteger(udg_hash, h, 7, wait)
        if ally and GetUnitState(target, UNIT_STATE_LIFE) > .405 then
            SetUnitState(target, UNIT_STATE_LIFE, GetUnitState(target, UNIT_STATE_LIFE) + heal)
        else
            if IsUnitType(target, UNIT_TYPE_MAGIC_IMMUNE) == false then
                UnitDamageTarget(caster, target, damage, false, false, ATTACK_TYPE_NORMAL, DAMAGE_TYPE_UNKNOWN, WEAPON_TYPE_WHOKNOWS)
            endif
        endif
    else
        DestroyTimer(t)
        ef = LoadEffectHandle(udg_hash, h, 3)
        DestroyEffect(ef)
        FlushChildHashtable(udg_hash, h)
    endif
endfunction

function Trig_Sorcerers_Talisman_Actions
    unit caster = GetManipulatingUnit()
    unit target = udg_Temp_Unit
    player p = GetOwningPlayer(caster)
    timer t = CreateTimer()
    integer h = GetHandleId(t)
    integer lvl
    item it = GetManipulatedItem()
    integer charges = GetItemCharges(it)
    integer id = GetItemTypeId(it)
    effect ef
    boolean ally
    real heal
    real damage
    integer wait
    if charges != 0 then
        SetItemCharges(it, charges + 1)
    endif
    if charges == 0 then
        SetItemCharges(it, 1)
    endif
    if GetItemCharges(it) <= 7 then
        SimError(p, "Для Применения необходимо минимум 8 душ.")
    else
        if id == 'I055' then
            lvl = 1
        endif
        if id == 'I056' then
            lvl = 2
        endif
        if id == 'I057' then
            lvl = 3
        endif
        if id == 'I058' then
            lvl = 4
        endif
        wait = 8 - lvl
        heal = (125. + 75. * lvl) / wait
        damage = (200. + 100. * lvl) / wait
        SetItemCharges(it, GetItemCharges(it) - 8)
        if IsUnitEnemy(target, p) and IsUnitType(target, UNIT_TYPE_STRUCTURE) == false and IsUnitType(target, UNIT_TYPE_MAGIC_IMMUNE) == false then
            ef = AddSpecialEffectTarget("Abilities\\Spells\\Orc\\Voodoo\\VoodooAuraTarget.mdl", target, "overhead")
            ally = false
        endif
        if IsUnitAlly(target, p) and IsUnitType(target, UNIT_TYPE_STRUCTURE) == false and IsUnitType(target, UNIT_TYPE_MAGIC_IMMUNE) == false then
            ef = AddSpecialEffectTarget("Abilities\\Spells\\Items\\StaffOfSanctuary\\Staff_Sanctuary_Target.mdl", target, "chest")
            ally = true
        endif
        DestroyEffectWithWait(AddSpecialEffectTarget("Abilities\\Spells\\Orc\\EtherealForm\\SpiritWalkerChange.mdl", caster, "origin"), 2.5)
        DestroyEffectWithWait(AddSpecialEffectTarget("Abilities\\Spells\\Orc\\EtherealForm\\SpiritWalkerChange.mdl", target, "origin"), 3.)
        SaveUnitHandle(udg_hash, h, 1, caster)
        SaveUnitHandle(udg_hash, h, 2, target)
        SaveEffectHandle(udg_hash, h, 3, ef)
        SaveBoolean(udg_hash, h, 4, ally)
        SaveReal(udg_hash, h, 5, heal)
        SaveReal(udg_hash, h, 6, damage)
        SaveInteger(udg_hash, h, 7, wait)
        TimerStart(t, 1., true, function Trig_Sorcerers_Talisman_Periodic_Actions)
    endif
endfunction

function Trig_Sorcerers_Talisman_Conditions returns boolean
    return GetItemTypeId(GetManipulatedItem()) == 'I055' or GetItemTypeId(GetManipulatedItem()) == 'I056' or GetItemTypeId(GetManipulatedItem()) == 'I057' or GetItemTypeId(GetManipulatedItem()) == 'I058'
endfunction

function InitTrig_Sorcerers_Talisman
    integer index = 0
    gg_trg_Sorcerers_Talisman = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Sorcerers_Talisman, Player(index), EVENT_PLAYER_UNIT_USE_ITEM, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Sorcerers_Talisman, Condition(function Trig_Sorcerers_Talisman_Conditions))
    TriggerAddAction(gg_trg_Sorcerers_Talisman, function Trig_Sorcerers_Talisman_Actions)
endfunction
