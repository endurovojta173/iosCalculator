//
//  ContentViewModel.swift
//  calculator
//
//  Created by Vojtěch Břenek on 18.03.2026.
//

class CalculatorViewModel{
    func calculate(number1: Int,number2: Int,operation: Operation) -> Int {
        switch operation {
        case .addition:
            return number1 + number2
        case .multiplication:
            return number1 * number2
        case .division:
            return number1 / number2
        case .substraction:
            return number1 - number2
        }
    }
}

