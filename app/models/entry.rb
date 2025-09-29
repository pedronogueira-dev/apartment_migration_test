class Entry < ApplicationRecord
  belongs_to :entry_type
  belongs_to :entry_point
end
