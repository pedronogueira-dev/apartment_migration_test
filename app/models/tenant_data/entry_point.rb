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
  include HasEntries

  self.table_name = "entry_points"
end
