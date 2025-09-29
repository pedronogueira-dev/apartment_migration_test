# == Schema Information
#
# Table name: entry_points
#
#  id         :integer          not null, primary key
#  serial_nr  :string
#  lat        :decimal(, )
#  long       :decimal(, )
#  created_at :datetime         not null
#  updated_at :datetime         not null
#

class Tenant::EntryPoint < Tenant::Record
  self.table_name = "entry_points"
  has_many :entries,
           -> { order(:recorded_at) },
           class_name: "Iot::Entry",
           foreign_key: :entry_point_id,
           inverse_of: :entry_point,
           dependent: :destroy
  validates :serial_nr, presence: true, uniqueness: true
  validates :lat, presence: true
  validates :long, presence: true
end
