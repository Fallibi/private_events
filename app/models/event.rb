class Event < ApplicationRecord
  # Creator relationship
  belongs_to :creator, class_name: 'User', foreign_key: 'creator_id'
  
  # Attendance relationships - Event has attendees
  has_many :attendances, foreign_key: 'attended_event_id', dependent: :destroy
  has_many :attendees, through: :attendances, source: :attendee
  
  # Validations
  validates :title, presence: true, length: { minimum: 3, maximum: 100 }
  validates :description, length: { maximum: 1000 }
  validates :location, presence: true, length: { maximum: 255 }
  validates :date, presence: true
  
  # Ensure events are in the future
  validate :date_cannot_be_in_the_past
  
  # Helper method: count of attendees
  def attendee_count
    attendees.count
  end
  
  private
  
  def date_cannot_be_in_the_past
    if date.present? && date < Date.current
      errors.add(:date, "can't be in the past")
    end
  end
end
