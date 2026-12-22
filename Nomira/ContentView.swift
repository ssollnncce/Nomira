import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack{
            ScrollView{
                VStack(spacing: 8){
                    ForEach(Flight.mocks) { flight in
                        FlightCard(flight: flight)
                    }
                }
                .padding(16)
            }
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .background(Color(red: 0, green: 0, blue: 0))
    }
}

#Preview {
    ContentView()
}
