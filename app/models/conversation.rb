class Conversation < ApplicationRecord
  belongs_to :experience
  validates :service_user, presence: true
  validates :service_provider, presence: true
  has_many :messages, dependent: :destroy
  accepts_nested_attributes_for :messages
end
