-- lua 5.5.1
local input = io.open("input.txt", "r")
local helper = require "calcDistance"

if input == nil then
    return
end

local order = {
    r = 0,
    o = 5, -- ordering has sorted into the most inefficient jumps possible
    y = 4,
    g = 3,
    b = 2,
    v = 1
}

local chars = {}
for char in input:lines(1) do
    -- print("the char: ", char)
    table.insert(chars, char)
end


local function sorter(a, b) -- lua sort is wack, had the right idea but had to compare to sebs js to figure out that my concept was right but I just didn't know lua sort well.
    -- print("a:", order[a], "b: ", order[b], "sub:", order[a] - order[b])
    local diff = order[a] - order[b]

    return diff < 0
end

table.sort(chars, sorter)

-- print(table.concat(chars))
local outFile = io.open("reordered.txt", "w")
if outFile == nil then
    print("wtf")
    return
end
outFile:write(table.concat(chars))
outFile:close()

local res = helper.calcDistance("reordered.txt")

print(res)

input:close()
