class AttendancesController < ApplicationController
  before_action :authenticate_user!
  before_action :set_event
  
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
end