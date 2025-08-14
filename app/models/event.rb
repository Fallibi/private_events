class Event < ApplicationRecord
  # Creator relationship
  belongs_to :creator, class_name: 'User', foreign_key: 'creator_id'
  
  # Attendance relationships
  has_many :attendances, foreign_key: 'attended_event_id', dependent: :destroy
  has_many :attendees, through: :attendances, source: :attendee
  
  # Invitation relationships
  has_many :invitations, dependent: :destroy
  has_many :invitees, through: :invitations, source: :invitee
  
  # Validations
  validates :title, presence: true, length: { minimum: 3, maximum: 100 }
  validates :description, length: { maximum: 1000 }
  validates :location, presence: true, length: { maximum: 255 }
  validates :date, presence: true
  validate :date_cannot_be_in_the_past
  
  # Scopes for time-based filtering (class methods)
  scope :past, -> { where('date < ?', Date.current).order(date: :desc) }
  scope :upcoming, -> { where('date >= ?', Date.current).order(date: :asc) }
  scope :public_events, -> { where(private: false) }
  scope :private_events, -> { where(private: true) }
  
  def attendee_count
    attendees.count
  end
  
  def invitation_count
    invitations.count
  end
  
  # Instance methods for individual events
  def past?
    date < Date.current
  end
  
  def upcoming?
    date >= Date.current
  end
  
  # Helper: who can view this event?
  def viewable_by?(user)
    return true unless private?  # Public events viewable by all
    return false unless user     # Private events require authentication
    user.can_access_event?(self)
  end
  
  private
  
  def date_cannot_be_in_the_past
    if date.present? && date < Date.current
      errors.add(:date, "can't be in the past")
    end
  end
end
