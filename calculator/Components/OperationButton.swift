//
//  OperationButton.swift
//  calculator
//
//  Created by Vojtěch Břenek on 18.03.2026.
//
import SwiftUI


enum Operation: String{
    case addition = "plus.circle"
    case substraction = "minus.circle"
    case division = "divide.circle"
    case multiplication = "multiply.circle"
}

struct OperationButton : View{
    var operation: Operation
    @Binding var selectedOperation: Operation
    
    
    var body : some View {
        Button("", systemImage: operation.rawValue) {
            selectedOperation = operation
            }
    }
}
