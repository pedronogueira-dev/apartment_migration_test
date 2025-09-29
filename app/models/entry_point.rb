class EntryPoint < ApplicationRecord
  has_many :entries, -> { order(recorded_at: :desc) }, dependent: :destroy
  validates :serial_nr, presence: true, uniqueness: true
  validates :lat, presence: true
  validates :long, presence: true
end
