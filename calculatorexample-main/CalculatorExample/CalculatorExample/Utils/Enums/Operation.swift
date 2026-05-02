//
//  Operation.swift
//  CalculatorExample
//
//  Created by Deniz on 2.05.2026.
//

import Foundation
enum Operation: Int {
    case add = 10
    case subtract = 11
    case multiply = 12
    case divide = 13
}
//input can be a number or an operation
enum Entry {
    case number(Double)
    case operation(Operation)
}
