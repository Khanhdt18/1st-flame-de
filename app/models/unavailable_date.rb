class UnavailableDate < ApplicationRecord
  validates :unavailable_date, presence: true
  belongs_to :user
end

