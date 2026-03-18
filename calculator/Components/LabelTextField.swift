//
//  LabelTextField.swift
//  calculator
//
//  Created by Vojtěch Břenek on 18.03.2026.
//
import SwiftUI

struct LabelTextField: View {
    var text: String
    @Binding var textValue: String
    var body: some View {
        Text(text)
            .font(Font.callout)
        TextField("0", text: $textValue)
            .textFieldStyle(.roundedBorder)
    }
}
