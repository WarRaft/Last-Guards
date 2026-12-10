function MaxStateModifierID takes unitstate u returns integer
    if u == UNIT_STATE_MAX_LIFE then
        return'A07A'
    elseif u == UNIT_STATE_MAX_MANA then
        return'A07E'
    endif
    return 0
endfunction

function SetUnitMaxState takes unit u, unitstate us, integer val
    integer i = MaxStateModifierID(us)
    integer c = val
    if i == 0 then
        return
    endif
    if c > 0 then
        loop
            exitwhen c == 0
            UnitAddAbility(u, i)
            if c >= 'd' then
                c = c - 'd'
                SetUnitAbilityLevel(u, i, 4)
            elseif c >= $A then
                c = c - $A
                SetUnitAbilityLevel(u, i, 3)
            else
                c = c - 1
                SetUnitAbilityLevel(u, i, 2)
            endif
            UnitRemoveAbility(u, i)
        endloop
    elseif c < 0 then
        c = -c
        loop
            exitwhen c == 0
            UnitAddAbility(u, i)
            if c >= 'd' then
                c = c - 'd'
                SetUnitAbilityLevel(u, i, 7)
            elseif c >= $A then
                c = c - $A
                SetUnitAbilityLevel(u, i, 6)
            else
                c = c - 1
                SetUnitAbilityLevel(u, i, 5)
            endif
            UnitRemoveAbility(u, i)
        endloop
    endif
endfunction
