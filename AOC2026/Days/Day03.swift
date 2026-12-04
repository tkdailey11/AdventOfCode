import Foundation
import AOCTools

public class Day03: AOCDay {
    public var dayNum: Int = 3
    public var part1Expected: Int? = 380 // ~0.014 seconds
    public var part2Expected: Int? = 1980 // ~2.246 seconds
    public var part1ExpectedSample: Int? = 0
    public var part2ExpectedSample: Int? = 1
    
    var grid: [Point2D: Bool] = [:]
    var trees: Set<Point2D> = []
    var maxX: Int = Int.min
    var maxY: Int = Int.min
    
    public func parseInput() {
        let contents = AOCTools.getRawInputStringForDay(dayNum, in: Bundle.module)
        grid = contents.parseGrid{ char, _ in
            char == "#" ? true : nil
        }
        trees = Set(grid.keys)
        
        if let maxXPoint = trees.max(by: { $0.x < $1.x }) {
            maxX = maxXPoint.x
        }
        
        if let maxYPoint = trees.max(by: { $0.y < $1.y }) {
            maxY = maxYPoint.y
        }
    }

    public func solvePart1() -> Int {
        var x = 0
        var y = 0
        var squareCount = 0
        
        while y < maxY + 1 {
            x = 0
            while x < maxX {
                //TODO: find an X
                if trees.contains(.init(x:x, y:y)) {
                    var nextX = x + 1
                    while nextX < maxX + 1 {
                        if trees.contains(.init(x: nextX, y: y)) {
                            //TODO: Use that diff and apply it to the y of both points and if points exist there add 1 to square count
                            let newY = y + (nextX - x)
                            if trees.contains(.init(x: x, y: newY)) && trees.contains(.init(x: nextX, y: newY)) {
                                squareCount += 1
                            }
                        }
                        nextX += 1
                    }
                }
                
                x += 1
            }
            
            y += 1
        }
        
        return squareCount
    }

    public func solvePart2() -> Int {
        let treesArr = Array(trees)
        let combinations = treesArr.combinationsWithoutRepetition(length: 2)
        var treeCount = 0
        
        combinations.forEach { pair in
            if pair.count == 2 {
                let first = pair[0]
                let second = pair[1]
                
                let side = second - first
                let rotatedNinety = side.turned(degrees: .ninety)
                
                if trees.contains(first + rotatedNinety) && trees.contains(second + rotatedNinety) {
                    treeCount += 1
                }
                
                let rotated270 = side.turned(degrees: .twoSeventy)
                
                if trees.contains(first + rotated270) && trees.contains(second + rotated270) {
                    treeCount += 1
                }
            }
        }
        
        return treeCount / 4
    }
}
