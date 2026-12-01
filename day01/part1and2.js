const fs = require("node:fs/promises")

async function main() {
    const input = await fs.readFile("input.txt")
    const lines = input.toString().trim().split("\n")
    const idCounts = new Map()
    
    for (let i = 0; i < lines.length; i++) {
        const line = lines[i];
        if (idCounts.has(line)) {
            let val = idCounts.get(line)
            idCounts.set(line, val + 1)
        } else {
            idCounts.set(line, 1)
        }
    }

    const outMap = new Map()

    idCounts.forEach((value, key) => {
        if (outMap.has(value)) {
            outMap.get(value).push(key)
        } else {
            outMap.set(value, [key])
        }
    })
    
    // console.log(outMap)
    let sortedCommonKeys = Array.from(outMap.keys()).sort().reverse()
    
    let idsSortedByCount = []
    
    sortedCommonKeys.forEach(key => {
        // console.log(outMap.get(key));
        
        idsSortedByCount = idsSortedByCount.concat(outMap.get(key))
    })
    
    // console.log(idsSortedByCount)

    console.log(`Part1 Result = ${idsSortedByCount[0] * idsSortedByCount[1] * idsSortedByCount[2]}`)
    const last = idsSortedByCount.length - 1
    console.log(`Part2 Result = ${idsSortedByCount[last] * idsSortedByCount[last - 1] * idsSortedByCount[last - 2]}`)
}

main()

