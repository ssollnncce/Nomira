import SwiftUI

struct FlightCard: View {
    let flight: Flight
    
    var body: some View {
        HStack(spacing: 16){
            VStack{
                Text(flight.scheduledDeparture, format: Date.FormatStyle(timeZone: flight.departureTimeZone)
                    .day())
                    .foregroundStyle(.white)
                    .font(.headline)
                Text(flight.estimatedDeparture, format: Date.FormatStyle(timeZone: flight.departureTimeZone)
                    .month(.abbreviated))
                    .foregroundStyle(.gray)
                    .font(.caption)
            }
            VStack {
                HStack{
                    Text("\(flight.from) to \(flight.to)")
                        .foregroundStyle(.white)
                        .font(.headline)
                    Spacer()
                }
                HStack{
                    Text("\(flight.number), \(flight.departureTimeText) to \(flight.arrivalTimeText)")
                        .foregroundStyle(.gray)
                        .font(.caption)
                    Spacer()
                }
            }
        }
        .padding()
        .frame(maxWidth: .infinity)
        .background(Color(red: 7/255, green: 6/255, blue: 13/255), in: RoundedRectangle(cornerRadius: 12))
        .overlay {
            RoundedRectangle(cornerRadius: 12)
                .strokeBorder(Color(red: 56/255, green: 52/255, blue: 80/255), lineWidth: 1)
        }
    }
}

#Preview {
    FlightCard(flight: Flight.mocks[0])
        .padding()
}
