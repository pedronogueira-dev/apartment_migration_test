module TenantData::EntryPoint::HasEntries
  extend ActiveSupport::Concern

  included do
    has_many :entries, class_name: "::IotData::Entry", foreign_key: "entry_point_id"
  end
end
