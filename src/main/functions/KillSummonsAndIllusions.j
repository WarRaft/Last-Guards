function KillSummonsAndIllusions takes group g
    unit Picked
    integer id
    loop
        Picked = FirstOfGroup(g)
        exitwhen Picked == null
        id = GetUnitTypeId(Picked)
        if IsUnitIllusion(Picked) or IsUnitType(Picked, UNIT_TYPE_SUMMONED) or id == 'h017' or id == 'h01D' or id == 'h01E' or id == 'h01F' or id == 'h01G' or id == 'h01G' and id != 'h00C' then
            KillUnit(Picked)
        endif
        GroupRemoveUnit(g, Picked)
    endloop
    GroupClear(g)
    DestroyGroup(g)
endfunction
