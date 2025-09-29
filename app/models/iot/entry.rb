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

class Iot::Entry < Iot::Record
  self.table_name = "entries"
  belongs_to :entry_type,
            class_name: "EntryType",
            foreign_key: :entry_type_id,
            optional: true
  belongs_to :entry_point,
              class_name: "Tenant::EntryPoint",
              foreign_key: :entry_point_id,
              inverse_of: :entries,
              optional: false
end
