class InvitationsController < ApplicationController
  before_action :authenticate_user!
  before_action :set_event
  before_action :authorize_creator!
  
  def create
    @invitee = User.find_by(email: invitation_params[:invitee_email])
    
    if @invitee.nil?
      redirect_to @event, alert: "User with email '#{invitation_params[:invitee_email]}' not found."
      return
    end
    
    @invitation = @event.invitations.build(invitee: @invitee)
    
    if @invitation.save
      redirect_to @event, notice: "Successfully invited #{@invitee.display_name}!"
    else
      redirect_to @event, alert: @invitation.errors.full_messages.join(', ')
    end
  end
  
  def destroy
    @invitation = @event.invitations.find(params[:id])
    invitee_name = @invitation.invitee.display_name
    
    if @invitation.destroy
      redirect_to @event, notice: "Removed #{invitee_name}'s invitation."
    else
      redirect_to @event, alert: "Unable to remove invitation."
    end
  end
  
  private
  
  def set_event
    @event = Event.find(params[:event_id])
  end
  
  def authorize_creator!
    unless current_user == @event.creator
      redirect_to @event, alert: "Only the event creator can manage invitations."
    end
  end
  
  def invitation_params
    params.require(:invitation).permit(:invitee_email)
  end
end
