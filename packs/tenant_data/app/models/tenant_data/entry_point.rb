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

class TenantData::EntryPoint < ::TenantData::ApplicationRecord
  self.table_name = "entry_points"

  validates :serial_nr, presence: true, uniqueness: true
  validates :lat, presence: true
  validates :long, presence: true
end
