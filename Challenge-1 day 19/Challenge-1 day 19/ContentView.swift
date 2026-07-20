import SwiftUI

extension UnitDuration {
    var displayName: String {
        if self == .seconds { return "Seconds" }
        if self == .minutes { return "Minutes" }
        if self == .hours   { return "Hours" }
        return symbol
    }
}

struct ContentView: View {
    @State var inputTimeUnitValue: String = ""

    @FocusState var isInputFocused: Bool
    @State var selectedInputUnit: UnitDuration = .seconds
    @State var selectedOutputUnit: UnitDuration = .hours
    @State var result: Double?

    let supportedUnits: [UnitDuration] = [.seconds, .minutes, .hours]

    var body: some View {
        NavigationStack {
            Form {
                Section {
                    Picker("Input Unit", selection: $selectedInputUnit) {
                        ForEach(supportedUnits, id: \.self) { unit in
                            Text(unit.displayName)
                                .tag(unit)
                        }
                    }

                    Picker("Output Unit", selection: $selectedOutputUnit) {
                        ForEach(supportedUnits, id: \.self) { unit in
                            Text(unit.displayName)
                                .tag(unit)
                        }
                    }

                    TextField("Enter the number of \(selectedInputUnit.displayName.lowercased())", text: $inputTimeUnitValue)
                        .focused($isInputFocused)
                        .keyboardType(.numberPad)
                }

                Section {
                    HStack {
                        Text("Your result: ")

                        if let result {
                            Text(result, format: .number)
                            Text(selectedOutputUnit.displayName.lowercased())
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
                        let value = Double(inputTimeUnitValue) ?? 0
                        let measurement = Measurement(value: value, unit: selectedInputUnit)
                        result = measurement.converted(to: selectedOutputUnit).value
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
