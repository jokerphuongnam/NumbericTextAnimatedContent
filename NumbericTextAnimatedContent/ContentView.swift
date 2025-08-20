import SwiftUI

struct ContentView: View {
    @State private var displayNumber = 0
    @State private var inputNumber = ""
    @State private var isDisabled = false
    
    var body: some View {
        VStack {
            Text("Your Number")
                .font(.largeTitle)
                .bold()
            
            Text("\(displayNumber)")
                .contentTransition(.numericText())
                .font(.largeTitle)
                .frame(maxWidth: .infinity, alignment: .leading)
                .padding(.horizontal, 16)
            
            HStack {
                Button {
                    withAnimation {
                        displayNumber -= 1
                    }
                } label: {
                    Text("Decrease")
                }
                .buttonStyle(.borderedProminent)
                    .disabled(isDisabled)
                
                Button {
                    withAnimation {
                        displayNumber += 1
                    }
                } label: {
                    Text("Increase")
                }
                .buttonStyle(.borderedProminent)
                    .disabled(isDisabled)
            }
            .padding(.horizontal, 16)
            
            
            HStack {
                TextField("Input number", text: $inputNumber)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .textFieldStyle(.roundedBorder)
                
                Button {
                    if let target = Int(inputNumber) {
                        isDisabled = true
                        Timer.scheduledTimer(withTimeInterval: 0.15, repeats: true) { timer in
                            if displayNumber == target {
                                timer.invalidate()
                                isDisabled = false
                            } else {
                                withAnimation(.bouncy(duration: 0.15)) {
                                    displayNumber += displayNumber < target ? 1 : -1
                                }
                            }
                        }
                    }
                } label: {
                    Text("Input")
                }
            }
            .padding(.horizontal, 16)
        }
    }
}

#Preview {
    ContentView()
}
