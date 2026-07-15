class CreateReports < ActiveRecord::Migration[7.1]
  def change
    create_table :reports do |t|
      t.string :name
      t.string :report_type
      t.references :patient, null: false, foreign_key: true

      t.timestamps
    end
  end
end
