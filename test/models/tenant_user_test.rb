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

require "test_helper"

class TenantUserTest < ActiveSupport::TestCase
  # test "the truth" do
  #   assert true
  # end
end
