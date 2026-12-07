//
//  HourlySeries.swift
//  OpenMeteo
//
//  Created by David Sherlock on 2026.
//
//  The hourly series: parallel arrays, one entry per stamp.
//

import Foundation

/// Hour-by-hour series, parallel arrays keyed by ``time``.
public struct HourlySeries: Codable, Sendable {

    /// Local hour stamps, ISO 8601 without zone.
    public let time: [String]

    /// Temperature at 2 m per hour.
    public let temperature: [Double?]?

    /// Chance of precipitation per hour, percent.
    public let precipitationProbability: [Double?]?

    /// WMO code per hour.
    public let weatherCode: [Int?]?

    /// Precipitation per hour.
    public let precipitation: [Double?]?

    /// UV index per hour.
    public let uvIndex: [Double?]?

    /// Wind speed at 10 m per hour.
    public let windSpeed: [Double?]?

    /// Wind direction at 10 m per hour, degrees.
    public let windDirection: [Double?]?

    /// Strongest gust at 10 m per hour.
    public let windGusts: [Double?]?

    /// Whether it is daylight in that hour.
    public let isDay: [Int?]?

    enum CodingKeys: String, CodingKey {
        case time
        case temperature = "temperature_2m"
        case precipitationProbability = "precipitation_probability"
        case weatherCode = "weather_code"
        case precipitation
        case uvIndex = "uv_index"
        case windSpeed = "wind_speed_10m"
        case windDirection = "wind_direction_10m"
        case windGusts = "wind_gusts_10m"
        case isDay = "is_day"
    }
}
