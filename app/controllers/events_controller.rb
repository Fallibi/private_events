class EventsController < ApplicationController
  before_action :authenticate_user!, except: [:index, :show]
  before_action :set_event, only: [:show]
  before_action :authorize_event_access!, only: [:show]
  
  def index
    if user_signed_in?
      # Signed-in users see all public events + their private events
      @events = Event.includes(:creator, :attendees)
                     .where(
                       "(private = ? OR creator_id = ? OR id IN (?) OR id IN (?))",
                       false, 
                       current_user.id,
                       current_user.invited_events.pluck(:id),
                       current_user.attended_events.pluck(:id)
                     ).order(date: :asc)
    else
      # Guests see only public events
      @events = Event.public_events.includes(:creator, :attendees).order(date: :asc)
    end
  end

  def show
    @attendees = @event.attendees.includes(:attendances)
    @invitees = @event.invitees if @event.private? && current_user == @event.creator
    @user_attendance = current_user&.attendances&.find_by(attended_event: @event)
    @new_invitation = Invitation.new if @event.private? && current_user == @event.creator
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
  
  def authorize_event_access!
    unless @event.viewable_by?(current_user)
      redirect_to root_path, alert: "You don't have permission to view this private event."
    end
  end
  
  def event_params
    params.require(:event).permit(:title, :description, :location, :date, :private)
  end
end
