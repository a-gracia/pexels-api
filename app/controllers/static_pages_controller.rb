class StaticPagesController < ApplicationController
  def index
    client = Pexels::Client.new

    if params[:id].present?
      @content = client.collections[params[:id]].media
    end
  end
end
