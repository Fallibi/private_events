class CreateEvents < ActiveRecord::Migration[8.0]
  def change
    create_table :events do |t|
      t.string :title, null: false
      t.text :description
      t.string :location, null: false  
      t.date :date, null: false
      t.boolean :private, default: true, null: false
      t.references :creator, null: false, foreign_key: { to_table: :users }

      t.timestamps
    end
    
    # Only added the date index because creator_id index is automatic
    add_index :events, :date
  end
end
