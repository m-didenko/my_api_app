class CreatePatients < ActiveRecord::Migration[7.1]
  def change
    create_table :patients do |t|
      t.string :name
      t.date :dob
      t.string :phone_number

      t.timestamps
    end
  end
end
