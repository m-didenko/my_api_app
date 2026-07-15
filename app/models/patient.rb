class Patient < ApplicationRecord
  has_many :reports
  has_many :physicians, -> { distinct }, through: :reports
  has_many :notes, as: :notable
end
