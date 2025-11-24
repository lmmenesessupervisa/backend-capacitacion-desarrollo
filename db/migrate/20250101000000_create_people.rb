class CreatePeople < ActiveRecord::Migration[7.0]
  def change
    create_table :people do |t|
      t.string :identification_number, null: false
      t.string :first_name, null: false
      t.string :last_name, null: false

      t.timestamps
    end
    
    add_index :people, :identification_number, unique: true
  end
end