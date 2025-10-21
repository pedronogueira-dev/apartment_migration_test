=begin

== Schema information for table 'tenants'

column_name     column_type     column_default

created_at      datetime        -
id              integer         -
subdomain       string          -
updated_at      datetime        -

=end
# == Schema Information
#
# Table name: tenants
#
#  id         :integer          not null, primary key
#  subdomain  :string
#  created_at :datetime         not null
#  updated_at :datetime         not null
#

class Tenant < ApplicationRecord
  # after_create :create_db
  # after_destroy :delete_db
  validates :subdomain, presence: true

  private

  # def create_db
  #   Apartment::Tenant.create(subdomain)
  #   ActiveRecord::Base.connection.execute("CREATE SCHEMA IF NOT EXISTS \"uuid-ossp\";")
  # end

  # def delete_db
  #   Apartment::Tenant.drop(subdomain)
  # end
end
