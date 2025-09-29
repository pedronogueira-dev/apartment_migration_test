class Tenant < ApplicationRecord
  after_create :create_db
  after_destroy :delete_db
  validates :subdomain, presence: true

  private

  def create_db
    Apartment::Tenant.create(subdomain)
  end

  def delete_db
    Apartment::Tenant.drop(subdomain)
  end
end
