=begin

== Schema information for table 'entry_types'

column_name     column_type     column_default

created_at      datetime        -
id              integer         -
key             string          -
name            string          -
updated_at      datetime        -

=end
# == Schema Information
#
# Table name: entry_types
#
#  id         :integer          not null, primary key
#  key        :string
#  name       :string
#  created_at :datetime         not null
#  updated_at :datetime         not null
#

class EntryType < ApplicationRecord
  validates :name, presence: true
end
