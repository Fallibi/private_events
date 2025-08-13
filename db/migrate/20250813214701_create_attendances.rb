class CreateAttendances < ActiveRecord::Migration[8.0]
  def change
    create_table :attendances do |t|
      t.references :attendee, null: false, foreign_key: { to_table: :users }
      t.references :attended_event, null: false, foreign_key: { to_table: :events }

      t.timestamps
    end
    
    # Prevent duplicate attendances
    add_index :attendances, [:attendee_id, :attended_event_id], unique: true, 
              name: 'index_attendances_on_attendee_and_event'
              
    # Performance indexes
    add_index :attendances, :attendee_id
    add_index :attendances, :attended_event_id
  end
end