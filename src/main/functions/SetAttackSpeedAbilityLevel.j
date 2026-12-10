function SetAttackSpeedAbilityLevel takes unit target, integer attackspeed
    integer as100
    integer as10
    integer as1
    integer unas100
    integer unas10
    integer unas1
    integer as
    integer unas
    integer itog100 = 0
    integer itog10 = 0
    integer itog1 = 0
    integer itog
    if GetUnitAbilityLevel(target, 'A0B3') <= 0 then
        UnitAddAbility(target, 'A0B3')
        UnitAddAbility(target, 'A0B4')
        UnitAddAbility(target, 'A0B5')
        UnitAddAbility(target, 'A0E9')
        UnitAddAbility(target, 'A0EA')
        UnitAddAbility(target, 'A0EB')
        UnitMakeAbilityPermanent(target, true, 'A0B3')
        UnitMakeAbilityPermanent(target, true, 'A0B4')
        UnitMakeAbilityPermanent(target, true, 'A0B5')
        UnitMakeAbilityPermanent(target, true, 'A0E9')
        UnitMakeAbilityPermanent(target, true, 'A0EA')
        UnitMakeAbilityPermanent(target, true, 'A0EB')
    endif
    as100 = GetUnitAbilityLevel(target, 'A0B5')
    as10 = GetUnitAbilityLevel(target, 'A0B4')
    as1 = GetUnitAbilityLevel(target, 'A0B3')
    unas100 = GetUnitAbilityLevel(target, 'A0EB')
    unas10 = GetUnitAbilityLevel(target, 'A0EA')
    unas1 = GetUnitAbilityLevel(target, 'A0E9')
    as = (as100 - 1) * 'd' + (as10 - 1) * $A + as1 - 1
    unas = (unas100 - 1) * 'd' + (unas10 - 1) * $A + unas1 - 1
    itog = as - unas
    if itog + attackspeed < $3E8 and itog + attackspeed > -$3E8 then
        itog = itog + attackspeed
        itog100 = itog / 'd'
        itog10 = (itog - itog100 * 'd') / $A
        itog1 = itog - itog100 * 'd' - itog10 * $A
        if itog100 >= 0 then
            SetUnitAbilityLevel(target, 'A0B5', itog100 + 1)
            SetUnitAbilityLevel(target, 'A0EB', 1)
        else
            SetUnitAbilityLevel(target, 'A0EB', -itog100 + 1)
            SetUnitAbilityLevel(target, 'A0B5', 1)
        endif
        if itog10 >= 0 then
            SetUnitAbilityLevel(target, 'A0B4', itog10 + 1)
            SetUnitAbilityLevel(target, 'A0EA', 1)
        else
            SetUnitAbilityLevel(target, 'A0EA', -itog10 + 1)
            SetUnitAbilityLevel(target, 'A0B4', 1)
        endif
        if itog1 >= 0 then
            SetUnitAbilityLevel(target, 'A0B3', itog1 + 1)
            SetUnitAbilityLevel(target, 'A0E9', 1)
        else
            SetUnitAbilityLevel(target, 'A0E9', -itog1 + 1)
            SetUnitAbilityLevel(target, 'A0B3', 1)
        endif
    else
        if itog + attackspeed >= $3E8 then
            SetUnitAbilityLevel(target, 'A0B5', $A)
            SetUnitAbilityLevel(target, 'A0B4', $A)
            SetUnitAbilityLevel(target, 'A0B3', $A)
            SetUnitAbilityLevel(target, 'A0EB', 1)
            SetUnitAbilityLevel(target, 'A0EA', 1)
            SetUnitAbilityLevel(target, 'A0E9', 1)
        endif
        if itog + attackspeed <= -$3E8 then
            SetUnitAbilityLevel(target, 'A0B5', 1)
            SetUnitAbilityLevel(target, 'A0B4', 1)
            SetUnitAbilityLevel(target, 'A0B3', 1)
            SetUnitAbilityLevel(target, 'A0EB', $A)
            SetUnitAbilityLevel(target, 'A0EA', $A)
            SetUnitAbilityLevel(target, 'A0E9', $A)
        endif
    endif
endfunction
