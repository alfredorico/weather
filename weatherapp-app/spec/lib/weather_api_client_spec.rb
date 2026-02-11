# spec/clients/weather_api_client_spec.rb

require "rails_helper"

RSpec.describe WeatherApiClient do
  let(:latitude) { 44.34 }
  let(:longitude) { 10.99 }
  let(:appid) { "test_appid" }
  let(:base_url) { "https://api.openweathermap.org/data/2.5/weather" }

  # NOTE for JIM: Use VCR instead.
  let(:successful_response) do
    {
      coord: { lon: 10.99, lat: 44.34 },
      weather: [
        { id: 804, main: "Clouds", description: "overcast clouds", icon: "04d" }
      ],
      base: "stations",
      main: {
        temp: 278.5,
        feels_like: 277.26,
        temp_min: 278.27,
        temp_max: 278.51,
        pressure: 996,
        humidity: 98,
        sea_level: 996,
        grnd_level: 929
      },
      visibility: 4125,
      wind: { speed: 1.69, deg: 334, gust: 3.01 },
      clouds: { all: 100 },
      dt: 1770815402,
      sys: {
        type: 2, id: 2004688,
        country: "IT", sunrise: 1770790925, sunset: 1770827918
      },
      timezone: 3600,
      id: 3163858,
      name: "Zocca",
      cod: 200
    }.to_json
  end

  before do
    stub_const("WeatherApiClient::APP_ID", appid)
  end

  describe "#fetch_weather" do
    context "when the API returns a successful response" do
      before do
        stub_request(:get, base_url)
          .with(query: { lat: latitude, lon: longitude, appid: appid })
          .to_return(status: 200, body: successful_response)
      end

      it "returns parsed JSON with weather data" do
        result = subject.fetch_weather(latitude: latitude, longitude: longitude)

        expect(result).to be_a(Hash)
        expect(result["main"]["temp"]).to eq(278.5)
        expect(result["main"]["humidity"]).to eq(98)
        expect(result["name"]).to eq("Zocca")
      end

      it "includes the expected top-level keys" do
        result = subject.fetch_weather(latitude: latitude, longitude: longitude)

        expect(result).to include("coord", "weather", "main", "sys", "name")
      end
    end

    context "when the API returns a 500 (server error)" do
      before do
        stub_request(:get, base_url)
          .with(query: { lat: latitude, lon: longitude, appid: appid })
          .to_return(status: 500, body: "Internal Server Error")
      end

      it "raises an ApiException" do
        expect { subject.fetch_weather(latitude: latitude, longitude: longitude) }.to raise_error(
          WeatherApiClient::ApiException
        )
      end
    end
  end
end