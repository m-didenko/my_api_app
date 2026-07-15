class Report < ApplicationRecord
  belongs_to :patient
  belongs_to :physician, optional: true
  has_many :notes, as: :notable
end
