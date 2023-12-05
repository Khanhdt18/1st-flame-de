class Experience < ApplicationRecord
  include Countriable

  DELIVERY_FEE = 5_00.freeze
  DELIVERY_FEE_MONEY = Money.new(DELIVERY_FEE)

  SERVICE_FEE = 5_000.freeze
  SERVICE_FEE_MONEY = Money.new(SERVICE_FEE)

  validates :name, presence: true
  validates :headline, presence: true
  validates :description, presence: true
  validates :address_1, presence: true
  validates :zip_code, presence: true
  validates :city, presence: true
  validates :country_code, presence: true

  monetize :price_cents, allow_nil: true
  monetize :service_fee_cents, allow_nil: true
  monetize :delivery_fee_cents, allow_nil: true

  geocoded_by :address
  after_validation :geocode, if: -> { latitude.blank? && longitude.blank? }
 
  belongs_to :user

  has_many_attached :images, dependent: :destroy
  has_many_attached :support_images_1, dependent: :destroy
  has_many_attached :support_images_2, dependent: :destroy
  has_many_attached :support_images_3, dependent: :destroy
  has_many_attached :support_images_4, dependent: :destroy

  has_many :reviews, as: :reviewable
  has_many :conversations, dependent: :destroy
  has_many :favorites, dependent: :destroy
  has_many :favorited_users, through: :favorites, source: :user
  has_many :reservations, dependent: :destroy
  has_many :payments, through: :reservations
  has_many :categories, dependent: :destroy
  accepts_nested_attributes_for :categories
  has_many :reserved_users, through: :reservations, source: :user 

  scope :city, ->(city) { where("lower(city) like ?", "%#{city.downcase}%") }
  scope :country_code, ->(country_code) { where("lower(country_code) like ?", "%#{country_code.downcase}%") }

  scope :after_delivery_date_and_time, -> (delivery_date, delivery_time) do 
    joins(:reservations).
      where.not("reservations.delivery_date < ?", Date.strptime(delivery_date, Date::DATE_FORMATS[:us_short_date])).
      where.not("reservations.delivery_time < ?", delivery_time)
  end

  def address
    #[address_1, address_2, city, state, country].compact.join(', ')
    # when we have real data, address_1 and address_2 should be used.
    [state,country_name].compact.join(', ')
  end

  def default_image
    images.first
  end

  def support_image_1
    support_images_1.first
  end

  def support_image_2
    support_images_2.first
  end

  def support_image_3
    support_images_3.first
  end

  def support_image_4
    support_images_4.first
  end


  def favorited_by?(user)
    return if user.nil?
    favorited_users.include?(user)
  end

  # this available dates is only for home page display
  # it is not total available dates
  def available_dates
    date_format = "%b %e"
    next_reservation = reservations.future_reservations.order(delivery_date: :asc).first
    next_second_reservation = reservations.future_reservations.order(delivery_date: :asc).second
    return Date.tomorrow.strftime(date_format)..Date.today.end_of_year.strftime(date_format) if next_reservation.nil?
    return next_reservation.delivery_date.strftime(date_format)..Date.today.end_of_year.strftime(date_format) if next_second_reservation.nil? 
    next_reservation.delivery_date.strftime(date_format)..next_second_reservation.delivery_date.strftime(date_format)
  end
  
  def disable_dates
    disable_dates = user.user_disable_dates
    disable_dates 
  end
end
