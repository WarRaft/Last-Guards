function SetAttackAbilityLevel takes unit target, integer damage
    integer a100
    integer a10
    integer a1
    integer una100
    integer una10
    integer una1
    integer a
    integer una
    integer itog100 = 0
    integer itog10 = 0
    integer itog1 = 0
    integer itog
    if GetUnitAbilityLevel(target, 'A07F') <= 0 then
        UnitAddAbility(target, 'A07F')
        UnitAddAbility(target, 'A07G')
        UnitAddAbility(target, 'A07I')
        UnitAddAbility(target, 'A09D')
        UnitAddAbility(target, 'A0E6')
        UnitAddAbility(target, 'A0E7')
        UnitMakeAbilityPermanent(target, true, 'A07F')
        UnitMakeAbilityPermanent(target, true, 'A07G')
        UnitMakeAbilityPermanent(target, true, 'A07I')
        UnitMakeAbilityPermanent(target, true, 'A09D')
        UnitMakeAbilityPermanent(target, true, 'A0E6')
        UnitMakeAbilityPermanent(target, true, 'A0E7')
    endif
    a100 = GetUnitAbilityLevel(target, 'A07I')
    a10 = GetUnitAbilityLevel(target, 'A07G')
    a1 = GetUnitAbilityLevel(target, 'A07F')
    una100 = GetUnitAbilityLevel(target, 'A0E7')
    una10 = GetUnitAbilityLevel(target, 'A0E6')
    una1 = GetUnitAbilityLevel(target, 'A09D')
    a = (a100 - 1) * 'd' + (a10 - 1) * $A + a1 - 1
    una = (una100 - 1) * 'd' + (una10 - 1) * $A + una1 - 1
    itog = a - una
    if itog + damage < $3E8 and itog + damage > -$3E8 then
        itog = itog + damage
        itog100 = itog / 'd'
        itog10 = (itog - itog100 * 'd') / $A
        itog1 = itog - itog100 * 'd' - itog10 * $A
        if itog100 >= 0 then
            SetUnitAbilityLevel(target, 'A07I', itog100 + 1)
            SetUnitAbilityLevel(target, 'A0E7', 1)
        else
            SetUnitAbilityLevel(target, 'A0E7', -itog100 + 1)
            SetUnitAbilityLevel(target, 'A07I', 1)
        endif
        if itog10 >= 0 then
            SetUnitAbilityLevel(target, 'A07G', itog10 + 1)
            SetUnitAbilityLevel(target, 'A0E6', 1)
        else
            SetUnitAbilityLevel(target, 'A0E6', -itog10 + 1)
            SetUnitAbilityLevel(target, 'A07G', 1)
        endif
        if itog1 >= 0 then
            SetUnitAbilityLevel(target, 'A07F', itog1 + 1)
            SetUnitAbilityLevel(target, 'A09D', 1)
        else
            SetUnitAbilityLevel(target, 'A09D', -itog1 + 1)
            SetUnitAbilityLevel(target, 'A07F', 1)
        endif
    else
        if itog + damage >= $3E8 then
            SetUnitAbilityLevel(target, 'A07I', $A)
            SetUnitAbilityLevel(target, 'A07G', $A)
            SetUnitAbilityLevel(target, 'A07F', $A)
            SetUnitAbilityLevel(target, 'A0E7', 1)
            SetUnitAbilityLevel(target, 'A0E6', 1)
            SetUnitAbilityLevel(target, 'A09D', 1)
        endif
        if itog + damage <= -$3E8 then
            SetUnitAbilityLevel(target, 'A07I', 1)
            SetUnitAbilityLevel(target, 'A07G', 1)
            SetUnitAbilityLevel(target, 'A07F', 1)
            SetUnitAbilityLevel(target, 'A0E7', $A)
            SetUnitAbilityLevel(target, 'A0E6', $A)
            SetUnitAbilityLevel(target, 'A09D', $A)
        endif
    endif
endfunction
