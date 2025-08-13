class EventsController < ApplicationController
  before_action :authenticate_user!, except: [:index, :show]
  before_action :set_event, only: [:show]
  
  def index
    @events = Event.includes(:creator, :attendees).order(date: :asc)
  end

  def show
    # Load attendees for display
    @attendees = @event.attendees.includes(:attendances)
    @user_attendance = current_user&.attendances&.find_by(attended_event: @event)
  end

  def new
    @event = current_user.created_events.build
  end

  def create
    @event = current_user.created_events.build(event_params)
    
    if @event.save
      redirect_to @event, notice: 'Event was successfully created!'
    else
      render :new, status: :unprocessable_entity
    end
  end
  
  private
  
  def set_event
    @event = Event.find(params[:id])
  end
  
  def event_params
    params.require(:event).permit(:title, :description, :location, :date, :private)
  end
end
