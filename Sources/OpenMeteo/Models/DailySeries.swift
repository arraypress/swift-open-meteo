//
//  DailySeries.swift
//  OpenMeteo
//
//  Created by David Sherlock on 2026.
//
//  The daily series: parallel arrays, one entry per day.
//

import Foundation

/// Day-by-day series, parallel arrays keyed by ``time``.
public struct DailySeries: Codable, Sendable {

    /// Dates, `YYYY-MM-DD`.
    public let time: [String]

    /// Daily maximum temperature.
    public let temperatureMax: [Double?]?

    /// Daily minimum temperature.
    public let temperatureMin: [Double?]?

    /// Highest precipitation chance in the day, percent.
    public let precipitationProbabilityMax: [Double?]?

    /// Total precipitation for the day.
    public let precipitationSum: [Double?]?

    /// WMO code summarising the day.
    public let weatherCode: [Int?]?

    /// Local sunrise stamps.
    public let sunrise: [String]?

    /// Local sunset stamps.
    public let sunset: [String]?

    /// The day's highest UV index.
    public let uvIndexMax: [Double?]?

    /// The day's strongest sustained wind at 10 m.
    public let windSpeedMax: [Double?]?

    /// The day's strongest gust at 10 m.
    public let windGustsMax: [Double?]?

    /// Seconds between sunrise and sunset.
    public let daylightDuration: [Double?]?

    enum CodingKeys: String, CodingKey {
        case time, sunrise, sunset
        case temperatureMax = "temperature_2m_max"
        case temperatureMin = "temperature_2m_min"
        case precipitationProbabilityMax = "precipitation_probability_max"
        case precipitationSum = "precipitation_sum"
        case weatherCode = "weather_code"
        case uvIndexMax = "uv_index_max"
        case windSpeedMax = "wind_speed_10m_max"
        case windGustsMax = "wind_gusts_10m_max"
        case daylightDuration = "daylight_duration"
    }
}
