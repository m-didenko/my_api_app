class Physician < ApplicationRecord
  has_many :reports
  has_many :patients, -> { distinct }, through: :reports
end
