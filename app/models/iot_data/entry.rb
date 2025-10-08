# == Schema Information
#
# Table name: entries
#
#  id             :integer          not null, primary key
#  value          :decimal(, )
#  recorded_at    :datetime
#  entry_type_id  :integer          not null
#  entry_point_id :integer          not null
#  created_at     :datetime         not null
#  updated_at     :datetime         not null
#
# Indexes
#
#  index_entries_on_entry_point_id  (entry_point_id)
#  index_entries_on_entry_type_id   (entry_type_id)
#

class IotData::Entry < ::IotData::ApplicationRecord
  self.table_name = "entries"
  include BelongsToEntryPoint
  include BelongsToEntryType
end
