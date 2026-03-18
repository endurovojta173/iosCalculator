//
//  calculatorApp.swift
//  calculator
//
//  Created by Vojtěch Břenek on 18.03.2026.
//

import SwiftUI

@main
struct CalculatorApp: App {
    var body: some Scene {
        WindowGroup {
            CalculatorView(viewModel:  CalculatorViewModel())
        }
    }
}
