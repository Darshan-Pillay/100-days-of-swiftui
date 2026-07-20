import SwiftUI

struct ContentView: View {
    @State var inputTimeUnitValue: String = ""
    
    @FocusState var isInputFocused: Bool
    @State var selectedInputUnit: SupportedTimeUnit = .second
    @State var selectedOutputUnit: SupportedTimeUnit = .hour
    @State var result: Double?
    
    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Picker("Input Unit", selection: $selectedInputUnit) {
                        ForEach(SupportedTimeUnit.allCases) { timeUnit in
                            Text(timeUnit.displayValue)
                                .tag(timeUnit)
                        }
                    }
                    
                    Picker("Output Unit", selection: $selectedOutputUnit) {
                        ForEach(SupportedTimeUnit.allCases) { timeUnit in
                            Text(timeUnit.displayValue)
                                .tag(timeUnit)
                        }
                    }
                    
                    TextField("Enter the number of \(selectedInputUnit.displayValue.lowercased())", text: $inputTimeUnitValue)
                        .focused($isInputFocused)
                        .keyboardType(.numberPad)
                }
                
                Section {
                    HStack {
                        Text("Your result: ")
                        
                        if let result {
                            Text(result, format: .number)
                            Text("\(selectedOutputUnit.displayValue.lowercased())")
                        }
                    }
                }
            }
            .navigationTitle("Convert between units of times")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                if isInputFocused {
                    Button("Done") {
                        isInputFocused = false
                    }
                }
            }
            .safeAreaInset(edge: .bottom) {
                Button(
                    role: .confirm,
                    action: {
                        
                        let convertedResult = convert(
                            value: Double(inputTimeUnitValue) ?? 0,
                            from: selectedInputUnit,
                            to: selectedOutputUnit
                        )
                        
                        result = convertedResult

                    },
                    label: {
                        Text("Convert your value")
                    }
                )
            }
        }
    }
}

#Preview {
    ContentView()
}
