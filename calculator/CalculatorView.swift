//
//  ContentView.swift
//  calculator
//
//  Created by Vojtěch Břenek on 18.03.2026.
//

import SwiftUI

struct CalculatorView: View {
    var viewModel: CalculatorViewModel
    
    @State var number1  : String = ""
    @State var number2  : String = ""
    @State var result  : String = ""
    @State var selectedOperation: Operation = .addition
    
    var body: some View {
        VStack(alignment: .leading){
            LabelTextField(text: "0", textValue: $number1)
            LabelTextField(text: "0", textValue: $number2)

            HStack{
                OperationButton(operation: .addition, selectedOperation: $selectedOperation)
                OperationButton(operation: .substraction , selectedOperation: $selectedOperation)
                OperationButton(operation: .multiplication, selectedOperation: $selectedOperation)
                OperationButton(operation: .division, selectedOperation: $selectedOperation)
            }
            
            Button("Calculate") {
                
                let number1Value = Int(number1) ?? 0
                let number2Value = Int(number2) ?? 0
                result = String(viewModel.calculate(number1: number1Value, number2: number2Value, operation: selectedOperation))
            }

            
            
            Text("Result is: \(result)" )
            
        }
        .padding()
    }
}




#Preview {
    CalculatorView(viewModel: CalculatorViewModel())
}
