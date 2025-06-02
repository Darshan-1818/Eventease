class GallaryController < ApplicationController
    before_action :authenticate_user!
  def index
    @event_gallary = Event.all
  end

  def search
  if params[:query].present?
    @events = Event.where("name LIKE ?", "%#{params[:query]}%")
  else
    @events = Event.all
  end

  render :index  # Reuse the index view to show results
end

  
end
