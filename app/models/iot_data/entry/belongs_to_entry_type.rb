module IotData::Entry::BelongsToEntryType
  extend ActiveSupport::Concern

  included do
    belongs_to :entry_type,
            class_name: "::EntryType",
            foreign_key: :entry_type_id,
            optional: false
  end
end
