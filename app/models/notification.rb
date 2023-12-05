class Notification < ApplicationRecord
  validates :content, presence: true, allow_blank: false
  validates :receiver, presence: true 
end
