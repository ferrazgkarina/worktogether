class Event < ApplicationRecord
  has_many :shifts, dependent: :destroy
  has_many :volunteers, through: :shifts

  validates :name, presence: true, uniqueness: true
  validates :description, presence: true
end
