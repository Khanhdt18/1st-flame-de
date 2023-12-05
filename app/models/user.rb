class User < ApplicationRecord
  # Include default devise modules. Others available are:
  # :confirmable, :lockable, :timeoutable, :trackable and :omniauthable
  validates :terms_of_service, inclusion: [1]
  
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable, :confirmable
  

  has_one :profile, dependent: :destroy

  has_many :favorites, dependent: :destroy
  has_many :unavailable_dates, dependent: :destroy
  has_many :favorited_experiences, through: :favorites, source: :experience
  has_many :reservations, dependent: :destroy
  has_many :payments, through: :reservations
  has_many :reserved_experiences, through: :reservations, source: :experience
  has_many :reviews, dependent: :destroy
  has_many :experiences, dependent: :destroy
  has_many :receiving_payments, through: :experiences, source: :payments

  ROLES = ["client", "admin"]


  validates :role, inclusion: { in: ROLES }, allow_nil: true


  after_create :create_profile
  def create_profile

    self.profile = Profile.new(language_1: "", language_2: "", language_3: "", intro: "",)
    save!
  end
  
  delegate :full_name, to: :profile

  def client?
    role == "client"
  end

  def admin?
    role == "admin"
  end

  def clientize!
    update!(role: "client", terms_of_service: "1")
  end

  def customer?
    role.blank?
  end

  
  def user_disable_dates
    # the date which were booked
    user_disable_dates = Array.new
    user_disable_dates = user_disable_dates.push(Date.yesterday.to_formatted_s(:us_short_date)) 

    experiences.where(status: "approved").each do |u| 
      u.reservations.future_reservations.each do |f|
        user_disable_dates = user_disable_dates.push(f.delivery_date.to_formatted_s(:us_short_date))
      end  
    end
    unavailable_dates.each do |i|
      user_disable_dates = user_disable_dates.push(i.unavailable_date.to_formatted_s(:us_short_date))
    end 
    user_disable_dates
  end

  def total_reviews
    total_reviews = 0
    experiences.each do |f|
      total_reviews = total_reviews + f.reviews_count
    end
    total_reviews 
  end
  def customer_reservations
    customer_reservations = Array.new 
    experiences.each do |f|
      f.reservations.each do |u|
        customer_reservations = customer_reservations.push(u) 
      end
    end
    customer_reservations.sort_by{ |f| f.created_at }.reverse
  end
  def to_confirm_reservations
    to_confirm_reservations = 0 
    experiences.each do |f|
      f.reservations.each do |u|
        if u.status == "submitted"
          to_confirm_reservations = to_confirm_reservations + 1
        end 
      end
    end
    to_confirm_reservations
  end
end
