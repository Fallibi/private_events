class UsersController < ApplicationController
  before_action :authenticate_user!

  def show
    @user = User.find(params[:id])
    @created_events = @user.created_events.includes(:creator, :attendees).order(date: :asc)
    # load attended_events in the view to avoid controller complexity
  end
end
