local M = {}

function M.calcDistance(inputFileName)
    local input = io.open(inputFileName, "r")
    if input == nil then
        return -1
    end

    -- because I am starting **ON** R I cant move 0, so its not in the list yet. This was my fuckass logic issue I missed
    local tape = {"o", "y", "g", "b", "v"}
    local distance = 0

    for char in input:lines(1) do
        -- print(char)
        if ("roygbv"):find(char) ~= nil then
            -- print("next char: ", char)
            while true do
                local head = table.remove(tape, 1)
                print("char: ", char, " head: ", head, " d: ", distance, "tape length: ", #tape)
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

    input:close()
    return distance
end

return M
