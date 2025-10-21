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

class IotData::Entry < ::IotData::Config.base_record_klass
  self.table_name = "entries"
end
