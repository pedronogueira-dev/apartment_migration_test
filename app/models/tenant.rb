# == Schema Information
#
# Table name: tenants
#
#  id         :integer          not null, primary key
#  subdomain  :string
#  created_at :datetime         not null
#  updated_at :datetime         not null
#

class Tenant < PublicRecord
  after_create :create_db, :migrate_schema
  # after_destroy :delete_db
  validates :subdomain, presence: true

  private

  def create_db
    user  = ActiveRecord::Base.connection_db_config.configuration_hash[:username]
    ApplicationRecord.connection.execute(%(CREATE SCHEMA IF NOT EXISTS "#{subdomain}" AUTHORIZATION "#{user}"))
  end

  # def delete_db
  #   Apartment::Tenant.drop(subdomain)
  # end
  #
  def migrate_schema
    # We’ll switch the search_path on the primary connection (Apartment does this)
    conn = ApplicationRecord.connection
    prev_path = conn.schema_search_path
    # Put tenant first so AR internal tables live inside the tenant schema:
    conn.schema_search_path = %("#{subdomain}")

    # Rails 8: build a MigrationContext explicitly and run
    schema_migration_klass =
      if ActiveRecord::Base.connection_pool.respond_to?(:schema_migration)
        ActiveRecord::Base.connection_pool.schema_migration
      else
        ActiveRecord::SchemaMigration
      end

    ctx = ActiveRecord::MigrationContext.new([ Rails.root.join("db/migrate").to_s ], schema_migration_klass)

    # Optional debugging; helpful first time you run this:
    # Rails.logger.info "Tenant #{schema}: found #{ctx.migrations.size} migrations"

    ctx.migrate
  ensure
    conn.schema_search_path = prev_path if prev_path
  end
end
