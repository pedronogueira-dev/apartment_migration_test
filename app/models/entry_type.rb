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
