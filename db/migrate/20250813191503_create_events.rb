class CreateEvents < ActiveRecord::Migration[8.0]
  def change
    create_table :events do |t|
      t.string :title, null: false
      t.text :description
      t.string :location, null: false  
      t.date :date, null: false
      t.boolean :private, default: true, null: false  # Security-first default
      t.references :creator, null: false, foreign_key: { to_table: :users }

      t.timestamps
    end
    
    # Index for creator lookups (User's created events)
    add_index :events, :creator_id
    # Index for date-based queries (upcoming/past)
    add_index :events, :date
  end
end
