class Event < ApplicationRecord
  # Explicit creator relationship
  belongs_to :creator, class_name: 'User', foreign_key: 'creator_id'
  
  # Validations
  validates :title, presence: true, length: { minimum: 3, maximum: 100 }
  validates :description, length: { maximum: 1000 }
  validates :location, presence: true, length: { maximum: 255 }
  validates :date, presence: true
  
  # Ensure events are in the future (business rule)
  validate :date_cannot_be_in_the_past
  
  private
  
  def date_cannot_be_in_the_past
    if date.present? && date < Date.current
      errors.add(:date, "can't be in the past")
    end
  end
end
