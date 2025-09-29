json.extract! entry_point, :id, :serial_nr, :lat, :long, :created_at, :updated_at
json.url entry_point_url(entry_point, format: :json)
