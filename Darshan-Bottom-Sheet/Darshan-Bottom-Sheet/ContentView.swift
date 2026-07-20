import SwiftUI

struct ContentView: View {
    @State private var isSheetPresented: Bool = false
    @State private var selectedDetent: PresentationDetent = .medium
    @State private var didChangeBackgroundColor: Bool = false
    
    var body: some View {
        
        VStack {
            Button("Toggle Background Color") {
                didChangeBackgroundColor.toggle()
            }
            
            Button("Show Sheet") {
                isSheetPresented.toggle()
            }
        }
        .frame(width: 500, height: 500)
        .background(didChangeBackgroundColor ? .red : .green)
        .sheet(isPresented: $isSheetPresented) {
            sheetContent
                .presentationDetents([.height(100), .medium, .fraction(0.7), .large], selection: $selectedDetent)
                .presentationBackgroundInteraction(.enabled(upThrough: .height(100)))
                .interactiveDismissDisabled()
        }
    }
    
    @ViewBuilder
    private var sheetContent: some View {
        switch selectedDetent {
        case .medium:
            Text("Medium Detent")
        case .fraction(0.7):
            Text("Fraction Detent")
        case .large:
            Text("Large Detent")
        case .height(100):
            Text("Height Detent")
        default:
            Text("Unknown Detent")
        }
    }
}

// MARK: - Custom Detents

extension PresentationDetent {
    static let small = PresentationDetent.custom(SmallDetent.self)
    static let compact = PresentationDetent.custom(CompactDetent.self)
    
    private struct SmallDetent: CustomPresentationDetent {
        static func height(in context: Context) -> CGFloat? {
            return 100
        }
    }
    
    private struct CompactDetent: CustomPresentationDetent {
        static func height(in context: Context) -> CGFloat? {
            max(50, min(context.maxDetentValue * 0.3, 200))
        }
    }
}

// MARK: - Preview

#Preview {
    ContentView()
}
