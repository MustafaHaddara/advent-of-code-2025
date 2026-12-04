//
//  day01.swift
//  advent-of-code-2025
//
//  Created by Mustafa Haddara on 2025-12-05.
//

import Foundation


// 6
//let testInput = """
//L68
//L30
//R48
//L5
//R60
//L55
//L1
//L99
//R14
//L82
//"""

// 3
let testInput = """
R50
L2
R3
"""

class Day01: Day {
    var input: String

    init(input: String = testInput) {
        self.input = input
    }

    func part1() -> String {
        var dial = 50
        var zeroCount = 0
        
        let instructions = self.input.split(separator: "\n")
        for instruction in instructions {
            let direction = instruction.first
            let startIndex = instruction.index(after: instruction.startIndex)
            let endIndex = instruction.endIndex
            let count = Int(instruction[startIndex..<endIndex])!
            switch (direction) {
            case "L":
                dial -= count
                break;
            case "R":
                dial += count
                break;
            default:
                print("invalid direction")
            }
            
            while (dial < 0) {
                dial = 100 + dial
            }
            while (dial >= 100) {
                dial = dial - 100
            }
            
            if (dial == 0) {
                zeroCount += 1
            }
        }
        
        return "\(zeroCount)"
    }

    func part2() -> String {
        var dial = 50
        var passZeroCount = 0

        let instructions = self.input.split(separator: "\n")

        print(dial, passZeroCount)

        var counted = false
        for instruction in instructions {
            let oldDial = dial
            let direction = instruction.first
            let startIndex = instruction.index(after: instruction.startIndex)
            let endIndex = instruction.endIndex
            let count = Int(instruction[startIndex..<endIndex])!
            switch (direction) {
            case "L":
                dial -= count
                break;
            case "R":
                dial += count
                break;
            default:
                print("invalid direction")
            }

//            while (dial >= 100) {
//                dial = dial - 100
//                if (counted) {
//                    counted = false
//                } else {
//                    passZeroCount += 1
//                }
//            }

//            while (dial < 0) {
//                dial = dial + 100
//                if (counted) {
//                    counted = false
//                } else {
//                    passZeroCount += 1
//                }
//            }
            
            let inc = (dial % 100) - (oldDial % 100)
            passZeroCount += inc

            print(dial, passZeroCount)
        }
        
        return "\(passZeroCount)"
    }
}
