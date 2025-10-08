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
