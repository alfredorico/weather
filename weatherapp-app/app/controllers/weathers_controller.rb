# app/controllers/weathers_controller.rb

class WeathersController < ApplicationController
  def new
    @coordinates = CoordinatesValidator.new
  end

  def show
    @coordinates = CoordinatesValidator.new(coordinates_params)

    unless @coordinates.valid?
      flash.now[:error] = @coordinates.errors.full_messages.join(", ")
      render :new, status: :unprocessable_entity and return
    end

    result = WeatherService.new.call(
      latitude: @coordinates.latitude,
      longitude: @coordinates.longitude
    )

    if result.success?
      @weather_data = result.payload
    else
      flash.now[:error] = result.error
      render :new, status: :bad_gateway
    end
  end

  private

  def coordinates_params
    params.require(:coordinates_validator).permit(:latitude, :longitude)
  end
end