trigger gg_trg_Mob_Dead_Create_Potion = null

function Trig_Mob_Dead_Create_Potion_Conditions returns boolean
    return (GetOwningPlayer(GetDyingUnit()) == Player($B) or GetOwningPlayer(GetDyingUnit()) == Player($A) or GetOwningPlayer(GetDyingUnit()) == Player(9) and GetRandomInt(1, 'd') <= 8 and IsUnitType(GetDyingUnit(), UNIT_TYPE_STRUCTURE) == false and GetUnitTypeId(GetDyingUnit()) != 'h00U' and IsUnitIllusion(GetDyingUnit()) == false and IsUnitType(GetDyingUnit(), UNIT_TYPE_SUMMONED) == false) != null
endfunction

function Trig_Mob_Dead_Create_Potion_Actions
    integer minint
    integer maxint
    integer numberwave = udg_Nomer_samoi_volni
    if numberwave >= 1 and numberwave <= 3 then
        minint = 1
    endif
    if numberwave >= 4 and numberwave <= 6 then
        minint = 3
    endif
    if numberwave >= 7 and numberwave <= 9 then
        minint = 5
    endif
    if numberwave >= $A then
        minint = 7
    endif
    if numberwave == 1 then
        maxint = 2
    endif
    if numberwave >= 2 and numberwave <= 4 then
        maxint = 4
    endif
    if numberwave >= 5 and numberwave <= 7 then
        maxint = 6
    endif
    if numberwave >= 8 then
        maxint = 8
    endif
    CreatePotion(GetUnitX(GetDyingUnit()), GetUnitY(GetDyingUnit()), minint, maxint)
endfunction

function InitTrig_Mob_Dead_Create_Potion
    integer index = 0
    gg_trg_Mob_Dead_Create_Potion = CreateTrigger()
    loop
        TriggerRegisterPlayerUnitEvent(gg_trg_Mob_Dead_Create_Potion, Player(index), EVENT_PLAYER_UNIT_DEATH, null)
        index = index + 1
        exitwhen index == 16
    endloop
    TriggerAddCondition(gg_trg_Mob_Dead_Create_Potion, Condition(function Trig_Mob_Dead_Create_Potion_Conditions))
    TriggerAddAction(gg_trg_Mob_Dead_Create_Potion, function Trig_Mob_Dead_Create_Potion_Actions)
endfunction
