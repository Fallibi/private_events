class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Creator relationship
  has_many :created_events, class_name: 'Event', foreign_key: 'creator_id', dependent: :destroy
  
  # Attendance relationships
  has_many :attendances, foreign_key: 'attendee_id', dependent: :destroy
  has_many :attended_events, through: :attendances, source: :attended_event
  
  # Invitation relationships
  has_many :invitations, foreign_key: 'invitee_id', dependent: :destroy
  has_many :invited_events, through: :invitations, source: :event
  
  def display_name
    email.split('@').first.capitalize
  end
  
  def attending?(event)
    attended_events.include?(event)
  end
  
  # New helper: is user invited to this event?
  def invited_to?(event)
    invitations.exists?(event: event)
  end
  
  # New helper: can user access this private event?
  def can_access_event?(event)
    return true unless event.private?  # Public events always accessible
    return true if self == event.creator
    return true if invited_to?(event)
    return true if attending?(event)
    false
  end
end
