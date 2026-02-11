class WeatherApiClient
  BASE_URL = "https://api.openweathermap.org/data/2.5/weather"
  APP_ID = Rails.application.credentials.weather_appid

  # Provide business exceptions to upper layers 
  class ApiException < StandardError; end

  def fetch_weather(latitude:, longitude:)
    result = RestClient.get(BASE_URL, {      
      params: {
        lat: latitude,
        lon: longitude,
        appid: APP_ID
      }
    })
    # TODO: Set timeouts
    JSON.parse(result.body)
  rescue RestClient::ExceptionWithResponse => e
    raise ApiException, "Weather api exception (HTTP #{e.http_code}): #{e.message}"
  end
end