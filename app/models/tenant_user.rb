=begin

== Schema information for table 'tenant_users'

column_name     column_type     column_default

created_at      datetime        -
id              integer         -
tenant_id       integer         -
updated_at      datetime        -
user_id         integer         -

=end
# == Schema Information
#
# Table name: tenant_users
#
#  id         :integer          not null, primary key
#  tenant_id  :integer          not null
#  user_id    :integer          not null
#  created_at :datetime         not null
#  updated_at :datetime         not null
#
# Indexes
#
#  index_tenant_users_on_tenant_id  (tenant_id)
#  index_tenant_users_on_user_id    (user_id)
#

class TenantUser < ApplicationRecord
  belongs_to :tenant
  belongs_to :user
end
