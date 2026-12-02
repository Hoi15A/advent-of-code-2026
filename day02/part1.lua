-- lua 5.5.1
local input = io.open("input.txt", "r")

if input == nil then
    return
end

local tape = {"r", "o", "y", "g", "b", "v"}
local distance = 0

for char in input:lines(1) do
    -- print(char)
    if ("roygbv"):find(char) ~= nil then
        -- print("next char: ", char)
        while true do
            local head = table.remove(tape, 1)
            -- print("char: ", char, " head: ", head, " d: ", distance, "tape length: ", #tape)
            distance = distance + 1

            if #tape == 0 then
                tape = {"r", "o", "y", "g", "b", "v"}
            end

            if head == char then
                break
            end
        end
    end
end

print(distance - 1)

input:close()
