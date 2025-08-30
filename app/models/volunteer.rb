class Volunteer < ApplicationRecord
  has_many :shifts
  validates :name, uniqueness: true
end
