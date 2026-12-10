function CountItemOfTypeOnUnit takes unit u, integer itemId returns integer
    integer index = 0
    integer count = 0
    item indexItem
    loop
        indexItem = UnitItemInSlot(u, index)
        if indexItem != null and GetItemTypeId(indexItem) == itemId then
            count = count + 1
        endif
        index = index + 1
        exitwhen index >= 6
    endloop
    return count
endfunction
