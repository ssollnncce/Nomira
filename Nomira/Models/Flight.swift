import Foundation
import SwiftUI

private extension TimeZone {
    static let belgrade = TimeZone(identifier: "Europe/Belgrade")!
    static let istanbul = TimeZone(identifier: "Europe/Istanbul")!
    static let doha = TimeZone(identifier: "Asia/Qatar")!
    static let lisbon = TimeZone(identifier: "Europe/Lisbon")!
    static let dubai = TimeZone(identifier: "Asia/Dubai")!
    static let newYork = TimeZone(identifier: "America/New_York")!
}

private extension Date {
    static func mock(day: Int, hour: Int, minute: Int, in timeZone: TimeZone) -> Date {
        let components = DateComponents(
            timeZone: timeZone,
            year: 2026, month: 12, day: day, hour: hour, minute: minute
        )
        return Calendar(identifier: .gregorian).date(from: components)!
    }
}

struct Flight: Identifiable, Equatable {
    var id: String { number }
    let number: String
    
    let fromIATA: String
    let toIATA: String
    let from: String
    let to: String
    
    var gate: String?
    
    let scheduledDeparture: Date
    let scheduledArrival: Date
    var estimatedDeparture: Date
    var estimatedArrival: Date
    
    let departureTimeZone: TimeZone
    let arrivalTimeZone: TimeZone
    
    var isCancelled = false
    
    var divertedAirport: String?
}

extension Flight {
    static let mocks: [Flight] = [
        Flight(number: "PE246", fromIATA: "BEG", toIATA: "IST", from: "Belgrade", to: "Istanbul", gate: "A4", scheduledDeparture: .mock(day: 25, hour: 10, minute: 15, in: .belgrade), scheduledArrival: .mock(day: 25, hour: 13, minute: 55, in: .istanbul), estimatedDeparture: .mock(day: 25, hour: 10, minute: 45, in: .belgrade), estimatedArrival: .mock(day: 25, hour: 14, minute: 25, in: .istanbul), departureTimeZone: .belgrade, arrivalTimeZone: .istanbul),
        Flight(number: "PE512", fromIATA: "IST", toIATA: "DOH", from: "Istanbul", to: "Doha", gate: "B12", scheduledDeparture: .mock(day: 25, hour: 17, minute: 0, in: .istanbul), scheduledArrival: .mock(day: 25, hour: 21, minute: 10, in: .doha), estimatedDeparture: .mock(day: 25, hour: 17, minute: 0, in: .istanbul), estimatedArrival: .mock(day: 25, hour: 21, minute: 10, in: .doha), departureTimeZone: .istanbul, arrivalTimeZone: .doha),
        Flight(number: "PE730", fromIATA: "BEG", toIATA: "LIS", from: "Belgrade", to: "Lisbon", gate: nil, scheduledDeparture: .mock(day: 27, hour: 8, minute: 0, in: .belgrade), scheduledArrival: .mock(day: 27, hour: 11, minute: 0, in: .lisbon), estimatedDeparture: .mock(day: 27, hour: 8, minute: 0, in: .belgrade), estimatedArrival: .mock(day: 27, hour: 11, minute: 0, in: .lisbon), departureTimeZone: .belgrade, arrivalTimeZone: .lisbon),
        Flight(number: "PE904", fromIATA: "BEG", toIATA: "DXB", from: "Belgrade", to: "Dubai", gate: "C1", scheduledDeparture: .mock(day: 28, hour: 22, minute: 30, in: .belgrade), scheduledArrival: .mock(day: 29, hour: 7, minute: 0, in: .dubai), estimatedDeparture: .mock(day: 28, hour: 22, minute: 30, in: .belgrade), estimatedArrival: .mock(day: 29, hour: 7, minute: 40, in: .dubai), departureTimeZone: .belgrade, arrivalTimeZone: .dubai),
        Flight(number: "TK3", fromIATA: "IST", toIATA: "JFK", from: "Istanbul", to: "New York", gate: "D9", scheduledDeparture: .mock(day: 22, hour: 8, minute: 5, in: .istanbul), scheduledArrival: .mock(day: 22, hour: 10, minute: 55, in: .newYork), estimatedDeparture: .mock(day: 22, hour: 8, minute: 56, in: .istanbul), estimatedArrival: .mock(day: 22, hour: 11, minute: 12, in: .newYork), departureTimeZone: .istanbul, arrivalTimeZone: .newYork)
    ]
    
    var departureTimeText: String {
            estimatedDeparture.formatted(
                Date.FormatStyle(date: .omitted, time: .shortened, timeZone: departureTimeZone))
    }
    var arrivalTimeText: String {
        estimatedArrival.formatted(
            Date.FormatStyle(date: .omitted, time: .shortened, timeZone: arrivalTimeZone)
        )
    }
    var departureDateText: String {
            scheduledDeparture.formatted(
                Date.FormatStyle(date: .abbreviated, time: .omitted, timeZone: departureTimeZone))
    }
    
    var departureDelayMinutes: Int {
        Int(estimatedDeparture.timeIntervalSince(scheduledDeparture) / 60)
    }
    
    var status: FlightStatus {
        if isCancelled {
            return .cancelled
        }
        if let divertedAirport {
            return .diverted(divertedAirport: divertedAirport)
        }
        if Date.now >= estimatedArrival {
            return .landed
        }
        if Date.now >= estimatedDeparture {
            return .onAir
        }
        if departureDelayMinutes > 0 {
            return .delayed(minutes: departureDelayMinutes)
        }
        return .onTime
    }
}

enum FlightStatus: Equatable {
    case onTime
    case delayed(minutes: Int)
    case cancelled
    case diverted(divertedAirport: String)
    case onAir
    case landed
}

extension FlightStatus {
    var title: String {
        switch self{
        case .onTime: "on time"
        case .delayed(let minutes): "delayed by \(minutes)min."
        case .cancelled: "cancelled"
        case .diverted(let divertedAirport): "diverted to \(divertedAirport)"
        case .onAir: "in flight"
        case .landed: "landed"
        }
    }
    
    var color: Color {
        switch self {
        case .onTime, .onAir, .landed: .green
        case .cancelled: .red
        case .delayed, .diverted: .yellow
            }
        }
    }
