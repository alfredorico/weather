class WeatherService
  def initialize
    @client = WeatherApiClient.new
  end

  def call(latitude:, longitude:)
    response = @client.fetch_weather(latitude: latitude, longitude: longitude)

    weather_data = weather_data(response)

    ServiceResult.success(weather_data)
  rescue WeatherApiClient::ApiException => e
    ServiceResult.failure(e.message)
  end

  private

  def weather_data(response)
    {
      city: response.dig("name"),
      country: response.dig("sys", "country"),
      temperature: response.dig("main", "temp"),
      weather: response.dig("weather").first&.dig("description"),
    }
  end
end