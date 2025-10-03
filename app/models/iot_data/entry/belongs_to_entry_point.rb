module IotData::Entry::BelongsToEntryPoint
  extend ActiveSupport::Concern

  included do
    belongs_to :entry_point,
              class_name: "TenantData::EntryPoint",
              foreign_key: :entry_point_id,
              inverse_of: :entries,
              optional: false
  end
end
