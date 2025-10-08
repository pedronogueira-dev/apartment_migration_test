# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end

def create_tenant_schema!(schema)
  return if ENV["USE_MULTI_DB"].present?

  connection = ActiveRecord::Base.connection
  connection.transaction do
    connection.execute("CREATE SCHEMA IF NOT EXISTS #{schema};")
    connection.schema_search_path = schema
      # SCHEMA DUMP
      verbose = ActiveRecord::Schema.verbose
      ActiveRecord::Schema.verbose = false
      load Rails.root.join("db", "schema.rb")
      ActiveRecord::Schema.verbose = verbose

      # VERSION UPDATE
      versions =
        connection.select_values("SET search_path TO public; SELECT version FROM schema_migrations;")
      versions.each do |v|
        query_cast = ActiveRecord::Relation::QueryAttribute.new(
                  "version", v, ActiveRecord::Type::String.new
                )
        connection.exec_insert("INSERT INTO schema_migrations (version) VALUES ($1) ON CONFLICT DO NOTHING",
                         "SQL", [ query_cast ])
      end
      # Ensure ar_internal_metadata has the current environment
      connection.exec_insert(<<~SQL, "SQL")
        INSERT INTO ar_internal_metadata (key, value, created_at, updated_at)
        VALUES ('environment', '#{Rails.env}', NOW(), NOW())
        ON CONFLICT (key) DO UPDATE
          SET value = EXCLUDED.value, updated_at = EXCLUDED.updated_at
      SQL
    ensure
      connection.schema_search_path = "public"
  end
end
# Create some tenants
ConnectionSwitcher.switch_shard("public") do
  return if Tenant.any? || Rails.env.test?
  Tenants::SHARDS.each do |subdomain|
    Tenant.find_or_initialize_by(subdomain: subdomain.to_s).save!
    create_tenant_schema!(subdomain.to_s)
  end
  User.find_or_initialize_by(email: "user1@test1.com").save!
  User.find_or_initialize_by(email: "user2@test.com").save!
  EntryType.find_or_initialize_by(name: "m3/s").save!
  EntryType.find_or_initialize_by(name: "m/s").save!
  EntryType.find_or_initialize_by(name: "bar").save!
end
ConnectionSwitcher.switch_shard("a") do
  TenantData::EntryPoint.find_or_initialize_by(serial_nr: "EP-001", lat: 40.7128, long: -74.0060).save!
  TenantData::EntryPoint.find_or_initialize_by(serial_nr: "EP-002", lat: 34.0522, long: -118.2437).save!
  TenantData::EntryPoint.find_or_initialize_by(serial_nr: "EP-003", lat: 51.5074, long: -0.1278).save!

  IotData::Entry.find_or_initialize_by(entry_type: EntryType.first, value: 100, recorded_at: Time.now, entry_point_id: TenantData::EntryPoint.first.id).save!
  IotData::Entry.find_or_initialize_by(entry_type: EntryType.first, value: 100, recorded_at: Time.now, entry_point_id: TenantData::EntryPoint.second.id).save!
  IotData::Entry.find_or_initialize_by(entry_type: EntryType.first, value: 100, recorded_at: Time.now, entry_point_id: TenantData::EntryPoint.third.id).save!

  IotData::Entry.find_or_initialize_by(entry_type: EntryType.second, value: 100, recorded_at: Time.now, entry_point_id: TenantData::EntryPoint.first.id).save!
end

ConnectionSwitcher.switch_shard("b") do
  TenantData::EntryPoint.find_or_initialize_by(serial_nr: "EP-001", lat: 50.728, long: -79.0160).save!
  IotData::Entry.find_or_initialize_by(entry_type: EntryType.second, value: 100, recorded_at: Time.now, entry_point_id: TenantData::EntryPoint.first.id).save!
end
