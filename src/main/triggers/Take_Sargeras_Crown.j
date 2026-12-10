trigger gg_trg_Take_Sargeras_Crown = null

function Trig_Take_Sargeras_Crown_Actions
    unit hero = GetTriggerUnit()
    integer id = GetItemTypeId(GetManipulatedItem())
    integer bonus = 0
    string smainstat = LoadStr(udg_hash, GetUnitTypeId(hero), 70)
    if id == 'I008' then
        bonus = $F
    endif
    if id == 'I009' then
        bonus = 30
    endif
    if id == 'I00L' then
        bonus = 45
    endif
    if smainstat == "str" then
        SetHeroStr(hero, GetHeroStr(hero, false) + bonus, true)
    endif
    if smainstat == "agi" then
        SetHeroAgi(hero, GetHeroAgi(hero, false) + bonus, true)
    endif
    if smainstat == "int" then
        SetHeroInt(hero, GetHeroInt(hero, false) + bonus, true)
    endif
endfunction

function Trig_Take_Sargeras_Crown_Conditions returns boolean
    return (GetItemTypeId(GetManipulatedItem()) == 'I008' or GetItemTypeId(GetManipulatedItem()) == 'I009' or GetItemTypeId(GetManipulatedItem()) == 'I00L' and IsUnitType(GetManipulatingUnit(), UNIT_TYPE_HERO)) != null
endfunction

function InitTrig_Take_Sargeras_Crown
    integer index = 0
    gg_trg_Take_Sargeras_Crown = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Take_Sargeras_Crown, Player(index), EVENT_PLAYER_UNIT_PICKUP_ITEM, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Take_Sargeras_Crown, Condition(function Trig_Take_Sargeras_Crown_Conditions))
    TriggerAddAction(gg_trg_Take_Sargeras_Crown, function Trig_Take_Sargeras_Crown_Actions)
endfunction
