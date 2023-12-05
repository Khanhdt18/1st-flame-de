class Reservation < ApplicationRecord
  belongs_to :experience
  belongs_to :user

  has_one :payment, dependent: :destroy
  
  validates :delivery_date, presence: true
  validates :delivery_time, presence: true

  scope :future_reservations, -> { where("delivery_date >= ?", Date.today).where(status: "confirmed")}
end
