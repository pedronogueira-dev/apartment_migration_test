# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# Create some tenants

ConnectionSwitcher.switch_shard("public") do
  return if Tenant.any? || Rails.env.test?
  Tenant.find_or_initialize_by(subdomain: "a").save

  Tenant.find_or_initialize_by(subdomain: "b").save

  User.find_or_initialize_by(email: "user1@test1.com").save
  User.find_or_initialize_by(email: "user2@test.com").save
  EntryType.find_or_initialize_by(name: "m3/s").save
  EntryType.find_or_initialize_by(name: "m/s").save
  EntryType.find_or_initialize_by(name: "bar").save
end

ConnectionSwitcher.switch_shard("a") do
  EntryPoint.find_or_initialize_by(serial_nr: "EP-001", lat: 40.7128, long: -74.0060).save
  EntryPoint.find_or_initialize_by(serial_nr: "EP-002", lat: 34.0522, long: -118.2437).save
  EntryPoint.find_or_initialize_by(serial_nr: "EP-003", lat: 51.5074, long: -0.1278).save
  Entry.find_or_initialize_by(entry_type: EntryType.first, value: 100, recorded_at: Time.now, entry_point_id: EntryPoint.first.id).save
  Entry.find_or_initialize_by(entry_type: EntryType.first, value: 100, recorded_at: Time.now, entry_point_id: EntryPoint.second.id).save
  Entry.find_or_initialize_by(entry_type: EntryType.first, value: 100, recorded_at: Time.now, entry_point_id: EntryPoint.third.id).save

  Entry.find_or_initialize_by(entry_type: EntryType.second, value: 100, recorded_at: Time.now, entry_point_id: EntryPoint.first.id).save
end

ConnectionSwitcher.switch_shard("b") do
  EntryPoint.find_or_initialize_by(serial_nr: "EP-101", lat: 50.728, long: -79.0160).save
  Entry.find_or_initialize_by(entry_type: EntryType.second, value: 100, recorded_at: Time.now, entry_point_id: EntryPoint.first.id).save
end
