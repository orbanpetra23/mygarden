require "net/http"
require "json"

class WeatherService
  LATITUDE = 47.34382
  LONGITUDE = 19.04335
  BASE_URL = "https://api.open-meteo.com/v1/forecast"

  def self.fetch_weather
    url = URI("#{BASE_URL}?latitude=#{LATITUDE}&longitude=#{LONGITUDE}&current=temperature_2m,precipitation,rain,wind_speed_10m&daily=temperature_2m_max,temperature_2m_min,precipitation_probability_max&timezone=auto")

    response = Net::HTTP.get_response(url)
    return nil unless response.is_a?(Net::HTTPSuccess)

    data = JSON.parse(response.body)

    {
      current_temperature: data.dig("current", "temperature_2m"),
      current_precipitation: data.dig("current", "precipitation"),
      current_rain: data.dig("current", "rain"),
      current_wind_speed: data.dig("current", "wind_speed_10m"),
      max_temperature: data.dig("daily", "temperature_2m_max", 0),
      min_temperature: data.dig("daily", "temperature_2m_min", 0),
      precipitation_probability_max: data.dig("daily", "precipitation_probability_max", 0)
    }
  rescue StandardError => e
    Rails.logger.error("WeatherService error: #{e.message}")
    nil
  end
end
