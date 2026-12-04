//
//  main.swift
//  advent-of-code-2025
//
//  Created by Mustafa Haddara on 2025-12-05.
//

import Foundation

let DAY_NUM = 1

let cwd = FileManager.default.currentDirectoryPath
let fileUrl = URL(fileURLWithPath: cwd).appendingPathComponent("data/day\(String(format: "%02d", DAY_NUM)).txt")
let data = try String(contentsOfFile: fileUrl.path(), encoding: .utf8)

//print(Day01().part2())
print(Day01(input: data).part2())
