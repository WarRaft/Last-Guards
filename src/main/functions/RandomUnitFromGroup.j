function RandomUnitFromGroup takes integer count, group g
    unit array u
    unit first = null
    unit random = null
    integer howunits = 0
    integer howunits2
    integer intran
    integer schetchik = 0
    GroupClear(udg_GroupRandomUnitFromGroup)
    loop
        first = FirstOfGroup(g)
        exitwhen first == null
        if first != null and GetUnitState(first, UNIT_STATE_LIFE) > .405 then
            howunits = howunits + 1
            u[howunits] = first
        endif
        GroupRemoveUnit(g, first)
    endloop
    howunits2 = howunits
    loop
        exitwhen howunits <= 0 or count <= schetchik
        intran = GetRandomInt(1, howunits)
        random = u[intran]
        GroupAddUnit(udg_GroupRandomUnitFromGroup, random)
        u[intran] = u[howunits]
        howunits = howunits - 1
        schetchik = schetchik + 1
        random = null
    endloop
    loop
        exitwhen howunits2 <= 0
        u[howunits2] = null
        howunits2 = howunits2 - 1
    endloop
    GroupClear(g)
    DestroyGroup(g)
endfunction
