class Message < ApplicationRecord
  belongs_to :conversation
  validates :content, presence: true, allow_blank: false
end
