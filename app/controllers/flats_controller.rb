require "open-uri"

class FlatsController < ApplicationController
  def index
    set_flats
  end

  def show
    set_flats

    @flat = @flats.find do |flat|
      flat["id"].to_i == params[:id].to_i
    end
  end

  private

  def set_flats
    url = "https://raw.githubusercontent.com/lewagon/flats-boilerplate/master/flats.json"
    json = URI.parse(url).read
    @flats = JSON.parse(json)
  end
end
