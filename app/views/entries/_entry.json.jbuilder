json.extract! entry, :id, :value, :recorded_at, :entry_type_id, :entry_point_id, :created_at, :updated_at
json.url entry_url(entry, format: :json)
