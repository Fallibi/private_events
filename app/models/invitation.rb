class Invitation < ApplicationRecord
  belongs_to :event
  belongs_to :invitee, class_name: 'User', foreign_key: 'invitee_id'
  
  # Validations
  validates :invitee_id, uniqueness: { scope: :event_id, 
                                      message: "has already been invited to this event" }
  
  # Business rules
  validate :cannot_invite_event_creator
  validate :cannot_invite_to_public_event
  validate :event_must_be_private
  
  private
  
  def cannot_invite_event_creator
    if invitee_id == event&.creator_id
      errors.add(:invitee, "cannot invite the event creator")
    end
  end
  
  def cannot_invite_to_public_event
    if event&.private == false
      errors.add(:event, "cannot send invitations to public events")
    end
  end
  
  def event_must_be_private
    if event && !event.private?
      errors.add(:event, "must be private to send invitations")
    end
  end
end