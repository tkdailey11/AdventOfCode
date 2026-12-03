import Foundation
import AOCTools

public class Day01: AOCDay {
    public var dayNum: Int = 1
    public var part1Expected: Int? = 76923790
    public var part2Expected: Int? = 117046800
    public var part1ExpectedSample: Int? = 186276
    public var part2ExpectedSample: Int? = 193050
    
    var histogram: [Int:Int] = [:]

    public func parseInput() {
        let contents = AOCTools.getRawInputStringForDay(dayNum, in: Bundle.module).allLines()
        contents.compactMap{ Int($0) ?? 0 }.forEach { histogram[$0, default: 0] += 1 }
    }

    public func solvePart1() -> Int {
        var scores: [Int] = []
        var i = 0
        while i < 3 {
            if let maxKey = histogram.max(by: { $0.value < $1.value })?.key {
                scores.append(maxKey)
                histogram.removeValue(forKey: maxKey)
            }
            i += 1
        }
        
        return scores.reduce(1){ res, val in
            res * val
        }
    }

    public func solvePart2() -> Int {
        var scores: [Int] = []
        var i = 0
        while i < 3 {
            if let minKey = histogram.min(by: { $0.value < $1.value })?.key {
                scores.append(minKey)
                histogram.removeValue(forKey: minKey)
            }
            i += 1
        }
        
        return scores.reduce(1){ res, val in
            res * val
        }
    }
}
