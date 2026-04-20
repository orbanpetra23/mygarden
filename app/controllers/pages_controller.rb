class PagesController < ApplicationController
  def home
    @weather = WeatherService.fetch_weather
    @plantings = Planting.all
    @plantings_by_location = @plantings.group_by(&:actual_location)
  end
end
