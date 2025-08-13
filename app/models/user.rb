class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # Creator relationship - User can create many events
  has_many :created_events, class_name: 'Event', foreign_key: 'creator_id', dependent: :destroy
  
  # Display name helper
  def display_name
    email.split('@').first.capitalize
  end
end
