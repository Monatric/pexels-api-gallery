class StaticPagesController < ApplicationController
  def home
    client = Pexels::Client.new(Figaro.env.pexels_api_key)
    collection_id = params[:search]
    begin
      collection = client.collections[collection_id]
      @photo_collection = collection.media
    rescue Pexels::APIError => e
      puts e.message
      @photo_collection = []
    end
  end
end
