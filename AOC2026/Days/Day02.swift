import Foundation
import AOCTools

public class Day02: AOCDay {
    public var dayNum: Int = 2
    public var part1Expected: Int? = 3341
    public var part2Expected: Int? = 5497
    public var part1ExpectedSample: Int? = 16
    public var part2ExpectedSample: Int? = 25
    
    var instructions: String = ""
    let positions: [Character: Int] = ["r": 0, "o": 1, "y": 2, "g": 3, "b": 4, "v": 5]
    
    /// Distance travelled going forward around the 6-color cycle from `from` to `to`.
    /// Landing on the same color means a full lap, so the result is 1...6, never 0.
    func distance(from: Int, to: Int) -> Int {
        let d = (((to - from) % 6) + 6) % 6
        return d == 0 ? 6 : d
    }

    public func parseInput() {
        let contents = AOCTools.getRawInputStringForDay(dayNum, in: Bundle.module).allLines()
        instructions = contents.first ?? ""
    }

    public func solvePart1() -> Int {
        var sum = 0
        var current = 0
        instructions.forEach{ instruction in
            if let pos = positions[instruction] {
                sum += distance(from: current, to: pos)
                current = pos
            }
        }
        
        return sum
    }

    public func solvePart2() -> Int {
        let histogram = instructions.occurrences()
        var sum = 0
        var last = 0
        
        if let rCount = histogram["r"] {
            sum += (rCount - 1) * 6
            sum += distance(from: last, to: 0)
        }

        if let vCount = histogram["v"] {
            sum += (vCount - 1) * 6
            let curr = positions["v"] ?? 0
            sum += distance(from: last, to: curr)
            last = curr
        }

        if let bCount = histogram["b"] {
            sum += (bCount - 1) * 6
            let curr = positions["b"] ?? 0
            sum += distance(from: last, to: curr)
            last = curr
        }

        if let gCount = histogram["g"] {
            sum += (gCount - 1) * 6
            let curr = positions["g"] ?? 0
            sum += distance(from: last, to: curr)
            last = curr
        }
 
        if let yCount = histogram["y"] {
            sum += (yCount - 1) * 6
            let curr = positions["y"] ?? 0
            sum += distance(from: last, to: curr)
            last = curr
        }

        if let oCount = histogram["o"] {
            sum += (oCount - 1) * 6
            let curr = positions["o"] ?? 0
            sum += distance(from: last, to: curr)
            last = curr
        }
        
        return sum
    }
}
