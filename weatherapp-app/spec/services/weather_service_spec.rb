# spec/services/weather_service_spec.rb

require "rails_helper"

RSpec.describe WeatherService do
  let(:latitude) { 44.34 }
  let(:longitude) { 10.99 }

  # NOTE for Jim: A simplified payload because this is mocked.
  let(:api_response) do
    {
      "name" => "Zocca",
      "sys" => { "country" => "IT" },
      "main" => { "temp" => 278.5 },
      "weather" => [
        { "id" => 804, "main" => "Clouds", "description" => "overcast clouds" }
      ]
    }
  end

  before do
    allow_any_instance_of(WeatherApiClient).to receive(:fetch_weather)
      .with(latitude: latitude, longitude: longitude)
      .and_return(api_response)
  end

  describe "#call" do
    context "when the API call is successful" do
      it "returns a successful ServiceResult object" do
        result = subject.call(latitude: latitude, longitude: longitude)

        expect(result).to be_success
        expect(result.payload).to eq(
          city: "Zocca",
          country: "IT",
          temperature: 278.5,
          weather: "overcast clouds"
        )
      end
    end

    context "when the API raises an ApiError" do
      before do
        allow_any_instance_of(WeatherApiClient).to receive(:fetch_weather)
          .and_raise(WeatherApiClient::ApiException, "Weather api exception (HTTP 500): Internal Server Error")
      end

      it "returns a failure ServiceResult" do
        result = subject.call(latitude: latitude, longitude: longitude)

        expect(result).to be_failure
        expect(result.error).to eq("Weather api exception (HTTP 500): Internal Server Error")
      end
    end
  end
end