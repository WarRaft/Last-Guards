trigger gg_trg_Lost_Charged_Staff_of_Lightning = null

function Trig_Lost_Charged_Staff_of_Lightning_Actions
    unit hero = GetTriggerUnit()
    integer h = GetHandleId(hero)
    integer i = LoadInteger(udg_hash, h, $8F)
    if i == 3 then
        DestroyEffect(LoadEffectHandle(udg_hash, h, $90))
    endif
    SaveInteger(udg_hash, h, $8F, 0)
endfunction

function Trig_Lost_Charged_Staff_of_Lightning_Conditions returns boolean
    return (GetItemTypeId(GetManipulatedItem()) == 'I01W' and IsUnitType(GetManipulatingUnit(), UNIT_TYPE_HERO)) != null
endfunction

function InitTrig_Lost_Charged_Staff_of_Lightning
    integer index = 0
    gg_trg_Lost_Charged_Staff_of_Lightning = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Lost_Charged_Staff_of_Lightning, Player(index), EVENT_PLAYER_UNIT_DROP_ITEM, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Lost_Charged_Staff_of_Lightning, Condition(function Trig_Lost_Charged_Staff_of_Lightning_Conditions))
    TriggerAddAction(gg_trg_Lost_Charged_Staff_of_Lightning, function Trig_Lost_Charged_Staff_of_Lightning_Actions)
endfunction
