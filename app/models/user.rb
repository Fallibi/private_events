class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Creator relationship - User creates events
  has_many :created_events, class_name: 'Event', foreign_key: 'creator_id', dependent: :destroy
  
  # Attendance relationships - User attends events
  has_many :attendances, foreign_key: 'attendee_id', dependent: :destroy
  has_many :attended_events, through: :attendances, source: :attended_event
  
  # Display name helper
  def display_name
    email.split('@').first.capitalize
  end
  
  # Helper method: is this user attending a specific event?
  def attending?(event)
    attended_events.include?(event)
  end
end