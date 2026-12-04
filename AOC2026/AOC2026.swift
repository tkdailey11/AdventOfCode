import Foundation
import AOCTools

public func getyear() -> AOCYear {
    AOCYear(yearNum: 2026, days: [
        Day01(),
        Day02(),
        Day03(),
    ])
}
