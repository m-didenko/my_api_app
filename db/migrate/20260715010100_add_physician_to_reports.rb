class AddPhysicianToReports < ActiveRecord::Migration[7.1]
  def change
    add_reference :reports, :physician, null: true, foreign_key: true
  end
end
