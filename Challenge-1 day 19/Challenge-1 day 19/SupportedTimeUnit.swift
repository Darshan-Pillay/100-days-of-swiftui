enum SupportedTimeUnit: String, Identifiable, CaseIterable {
    case second
    case minute
    case hour
    case day
    
    var id: String { self.rawValue }
    
    var displayValue: String {
        switch self {
        case .day:
            "Days"
        case .hour:
            "Hours"
        case .minute:
            "Minutes"
        case .second:
            "Seconds"
        }
    }

    var secondsPerUnit: Double {
        switch self {
        case .second: 1
        case .minute: 60
        case .hour:   60 * 60
        case .day:    60 * 60 * 24
        }
    }
}

func convert(
    value: Double,
    from input: SupportedTimeUnit,
    to output: SupportedTimeUnit
) -> Double {
    let valueInSeconds = value * input.secondsPerUnit
    return valueInSeconds / output.secondsPerUnit
}
