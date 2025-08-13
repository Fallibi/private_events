class EventsController < ApplicationController
  before_action :authenticate_user!, except: [:index, :show]
  
  def index
    
  end

  def show
    
  end

  def new
    
  end

  def create
    redirect_to root_path, notice: 'Event creation coming in Phase 3'
  end
end
