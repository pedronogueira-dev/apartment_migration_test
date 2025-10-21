=begin

== Schema information for table 'users'

column_name     column_type     column_default

created_at      datetime        -
email           string          -
id              integer         -
updated_at      datetime        -

=end
# == Schema Information
#
# Table name: users
#
#  id         :integer          not null, primary key
#  email      :string
#  created_at :datetime         not null
#  updated_at :datetime         not null
#

class User < ApplicationRecord
end
