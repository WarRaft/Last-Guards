trigger gg_trg_Rune_PickedUp = null

function Trig_Rune_PickedUp_End_Immunity_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit hero = LoadUnitHandle(udg_hash, h, 1)
    SetArmorAbilityLevel(hero, -50)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Rune_PickedUp_End_Damage_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit hero = LoadUnitHandle(udg_hash, h, 1)
    integer damage = LoadInteger(udg_hash, h, 6)
    effect ef
    damage = 20 + 5 * GetHeroLevel(hero)
    SetAttackAbilityLevel(hero, -damage)
    ef = LoadEffectHandle(udg_hash, h, 2)
    DestroyEffect(ef)
    ef = LoadEffectHandle(udg_hash, h, 3)
    DestroyEffect(ef)
    ef = LoadEffectHandle(udg_hash, h, 4)
    DestroyEffect(ef)
    ef = LoadEffectHandle(udg_hash, h, 5)
    DestroyEffect(ef)
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Rune_PickedUp_End_Regeneration_Actions
    timer t = GetExpiredTimer()
    integer h = GetHandleId(t)
    unit hero = LoadUnitHandle(udg_hash, h, 1)
    real hp = LoadReal(udg_hash, h, 2)
    real mp = LoadReal(udg_hash, h, 3)
    SetUnitLifeAndManaRegeneration(hero, "life", R2I(-hp / 20))
    SetUnitLifeAndManaRegeneration(hero, "mana", R2I(-mp / 20))
    FlushChildHashtable(udg_hash, h)
    DestroyTimer(t)
endfunction

function Trig_Rune_PickedUp_Actions
    item rune = GetManipulatedItem()
    unit hero = GetManipulatingUnit()
    integer id = GetItemTypeId(rune)
    unit dammi
    real hp
    real mp
    timer t
    integer h
    effect ef
    integer damage
    real x = GetUnitX(hero)
    real y = GetUnitY(hero)
    real dist1 = SquareRoot((x - udg_Rune_Position_X[1]) * (x - udg_Rune_Position_X[1]) + (y - udg_Rune_Position_Y[1]) * (y - udg_Rune_Position_Y[1]))
    real dist2 = SquareRoot((x - udg_Rune_Position_X[2]) * (x - udg_Rune_Position_X[2]) + (y - udg_Rune_Position_Y[2]) * (y - udg_Rune_Position_Y[2]))
    real dist3 = SquareRoot((x - udg_Rune_Position_X[3]) * (x - udg_Rune_Position_X[3]) + (y - udg_Rune_Position_Y[3]) * (y - udg_Rune_Position_Y[3]))
    integer runepos = 0
    if dist1 < 500. then
        runepos = 1
    endif
    if dist2 < 500. then
        runepos = 2
    endif
    if dist3 < 500. then
        runepos = 3
    endif
    if id == 'I013' then
        t = CreateTimer()
        h = GetHandleId(t)
        dammi = CreateUnit(GetOwningPlayer(hero), 'h00U', GetUnitX(hero), GetUnitY(hero), .0)
        UnitApplyTimedLife(dammi, 'BTLF', 1.)
        UnitAddAbility(dammi, 'A0O6')
        IssueTargetOrderById(dammi, $D00C0, hero)
        hp = GetUnitState(hero, UNIT_STATE_MAX_LIFE)
        mp = GetUnitState(hero, UNIT_STATE_MAX_MANA)
        SetUnitLifeAndManaRegeneration(hero, "life", R2I(hp / 20))
        SetUnitLifeAndManaRegeneration(hero, "mana", R2I(mp / 20))
        SaveUnitHandle(udg_hash, h, 1, hero)
        SaveReal(udg_hash, h, 2, hp)
        SaveReal(udg_hash, h, 3, mp)
        TimerStart(t, 10., false, function Trig_Rune_PickedUp_End_Regeneration_Actions)
        t = null
        dammi = null
    endif
    if id == 'I014' then
        t = CreateTimer()
        h = GetHandleId(t)
        damage = 20 + 5 * GetHeroLevel(hero)
        SetAttackAbilityLevel(hero, damage)
        SaveUnitHandle(udg_hash, h, 1, hero)
        ef = AddSpecialEffectTarget("Effects\\Prismatic Missile Fixed.mdl", hero, "hand,left")
        SaveEffectHandle(udg_hash, h, 2, ef)
        ef = AddSpecialEffectTarget("Effects\\Prismatic Missile Fixed.mdl", hero, "hand,right")
        SaveEffectHandle(udg_hash, h, 3, ef)
        ef = AddSpecialEffectTarget("Effects\\Prismatic Missile Fixed.mdl", hero, "weapon")
        SaveEffectHandle(udg_hash, h, 4, ef)
        ef = AddSpecialEffectTarget("Effects\\Prismatic Missile Fixed.mdl", hero, "overhead")
        SaveEffectHandle(udg_hash, h, 5, ef)
        SaveInteger(udg_hash, h, 6, damage)
        TimerStart(t, 20., false, function Trig_Rune_PickedUp_End_Damage_Actions)
        t = null
    endif
    if id == 'I016' then
        dammi = CreateUnit(GetOwningPlayer(hero), 'h00U', GetUnitX(hero), GetUnitY(hero), .0)
        UnitApplyTimedLife(dammi, 'BTLF', 1.)
        UnitAddAbility(dammi, 'A0O7')
        IssueTargetOrderById(dammi, $D0132, hero)
        dammi = null
    endif
    if id == 'I017' then
        t = CreateTimer()
        h = GetHandleId(t)
        dammi = CreateUnit(GetOwningPlayer(hero), 'h00U', GetUnitX(hero), GetUnitY(hero), .0)
        UnitApplyTimedLife(dammi, 'BTLF', 1.)
        UnitAddAbility(dammi, 'A0O8')
        IssueTargetOrderById(dammi, $D00DA, hero)
        SetArmorAbilityLevel(hero, 50)
        SaveUnitHandle(udg_hash, h, 1, hero)
        TimerStart(t, 12., false, function Trig_Rune_PickedUp_End_Immunity_Actions)
    endif
    udg_Is_Rune_On_Position[runepos] = false
    RemoveItem(rune)
endfunction

function Trig_Rune_PickedUp_Conditions returns boolean
    return GetItemTypeId(GetManipulatedItem()) == 'I013' or GetItemTypeId(GetManipulatedItem()) == 'I014' or GetItemTypeId(GetManipulatedItem()) == 'I016' or GetItemTypeId(GetManipulatedItem()) == 'I017'
endfunction

function InitTrig_Rune_PickedUp
    integer index = 0
    gg_trg_Rune_PickedUp = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Rune_PickedUp, Player(index), EVENT_PLAYER_UNIT_PICKUP_ITEM, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Rune_PickedUp, Condition(function Trig_Rune_PickedUp_Conditions))
    TriggerAddAction(gg_trg_Rune_PickedUp, function Trig_Rune_PickedUp_Actions)
endfunction
