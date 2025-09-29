# namespace :db do
#   desc "Drop tenant schemas before dropping DB"
#   task drop: :environment do
#     puts "Dropping tenant schemas..."
#     tenant_schemas = Apartment.tenant_names

#     tenant_schemas.each do |tenant|
#       puts "Dropping tenant schema: #{tenant}"
#       Apartment::Tenant.drop(tenant) rescue puts "Schema #{tenant} may not exist or already dropped."
#     end
#     ActiveRecord::Base.connection.disconnect!
#     puts "Dropping database..."
#     Rake::Task["db:drop"].invoke
#   end
# end
