class Attendance < ApplicationRecord
  # Explicit associations - avoid Rails defaults
  belongs_to :attendee, class_name: 'User', foreign_key: 'attendee_id'
  belongs_to :attended_event, class_name: 'Event', foreign_key: 'attended_event_id'
  
  # Prevent duplicate attendances at model level too
  validates :attendee_id, uniqueness: { scope: :attended_event_id, 
                                       message: "is already attending this event" }
  
  # Business rule: can't attend your own event
  validate :cannot_attend_own_event
  
  private
  
  def cannot_attend_own_event
    if attendee_id == attended_event&.creator_id
      errors.add(:attendee, "can't attend their own event")
    end
  end
end
