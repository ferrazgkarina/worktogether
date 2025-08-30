class Shift < ApplicationRecord
  belongs_to :volunteer
  belongs_to :event

  validates :event, presence: true
  validates :volunteer, presence: true
  validates :volunteer_id, uniqueness: { scope: :event_id }
  validates :feedback, lenght: { minimum: 6 }
end
