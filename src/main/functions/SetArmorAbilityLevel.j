function SetArmorAbilityLevel takes unit target, integer armor
    integer d100
    integer d10
    integer d1
    integer und100
    integer und10
    integer und1
    integer def
    integer undef
    integer itog100 = 0
    integer itog10 = 0
    integer itog1 = 0
    integer itog
    if GetUnitAbilityLevel(target, 'A0AG') <= 0 then
        UnitAddAbility(target, 'A0AG')
        UnitAddAbility(target, 'A0AH')
        UnitAddAbility(target, 'A087')
        UnitAddAbility(target, 'A0AS')
        UnitAddAbility(target, 'A0AT')
        UnitAddAbility(target, 'A0D8')
        UnitMakeAbilityPermanent(target, true, 'A0AG')
        UnitMakeAbilityPermanent(target, true, 'A0AH')
        UnitMakeAbilityPermanent(target, true, 'A087')
        UnitMakeAbilityPermanent(target, true, 'A0AS')
        UnitMakeAbilityPermanent(target, true, 'A0AT')
        UnitMakeAbilityPermanent(target, true, 'A0D8')
    endif
    d100 = GetUnitAbilityLevel(target, 'A087')
    d10 = GetUnitAbilityLevel(target, 'A0AH')
    d1 = GetUnitAbilityLevel(target, 'A0AG')
    und100 = GetUnitAbilityLevel(target, 'A0D8')
    und10 = GetUnitAbilityLevel(target, 'A0AT')
    und1 = GetUnitAbilityLevel(target, 'A0AS')
    def = (d100 - 1) * 'd' + (d10 - 1) * $A + d1 - 1
    undef = (und100 - 1) * 'd' + (und10 - 1) * $A + und1 - 1
    itog = def - undef
    if itog + armor < $3E8 and itog + armor > -$3E8 then
        itog = itog + armor
        itog100 = itog / 'd'
        itog10 = (itog - itog100 * 'd') / $A
        itog1 = itog - itog100 * 'd' - itog10 * $A
        if itog100 >= 0 then
            SetUnitAbilityLevel(target, 'A087', itog100 + 1)
            SetUnitAbilityLevel(target, 'A0D8', 1)
        else
            SetUnitAbilityLevel(target, 'A0D8', -itog100 + 1)
            SetUnitAbilityLevel(target, 'A087', 1)
        endif
        if itog10 >= 0 then
            SetUnitAbilityLevel(target, 'A0AH', itog10 + 1)
            SetUnitAbilityLevel(target, 'A0AT', 1)
        else
            SetUnitAbilityLevel(target, 'A0AT', -itog10 + 1)
            SetUnitAbilityLevel(target, 'A0AH', 1)
        endif
        if itog1 >= 0 then
            SetUnitAbilityLevel(target, 'A0AG', itog1 + 1)
            SetUnitAbilityLevel(target, 'A0AS', 1)
        else
            SetUnitAbilityLevel(target, 'A0AS', -itog1 + 1)
            SetUnitAbilityLevel(target, 'A0AG', 1)
        endif
    else
        if itog + armor >= $3E8 then
            SetUnitAbilityLevel(target, 'A087', $A)
            SetUnitAbilityLevel(target, 'A0AH', $A)
            SetUnitAbilityLevel(target, 'A0AG', $A)
            SetUnitAbilityLevel(target, 'A0D8', 1)
            SetUnitAbilityLevel(target, 'A0AT', 1)
            SetUnitAbilityLevel(target, 'A0AS', 1)
        endif
        if itog + armor <= -$3E8 then
            SetUnitAbilityLevel(target, 'A087', 1)
            SetUnitAbilityLevel(target, 'A0AH', 1)
            SetUnitAbilityLevel(target, 'A0AG', 1)
            SetUnitAbilityLevel(target, 'A0D8', $A)
            SetUnitAbilityLevel(target, 'A0AT', $A)
            SetUnitAbilityLevel(target, 'A0AS', $A)
        endif
    endif
endfunction
