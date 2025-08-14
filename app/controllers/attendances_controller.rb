class AttendancesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_event
  before_action :authorize_attendance!
  
  def create
    @attendance = @event.attendances.build(attendee: current_user)
    
    if @attendance.save
      redirect_to @event, notice: 'Successfully joined the event!'
    else
      redirect_to @event, alert: @attendance.errors.full_messages.join(', ')
    end
  end
  
  def destroy
    @attendance = @event.attendances.find_by(attendee: current_user)
    
    if @attendance&.destroy
      redirect_to @event, notice: 'You have left the event.'
    else
      redirect_to @event, alert: 'Unable to leave event.'
    end
  end
  
  private
  
  def set_event
    @event = Event.find(params[:event_id])
  end
  
  def authorize_attendance!
    # Check if user can access this event for attendance
    unless @event.viewable_by?(current_user)
      redirect_to root_path, alert: "You don't have permission to attend this private event."
    end
  end
end