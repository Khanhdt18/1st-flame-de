# frozen_string_literal: true

class ReservationPaymentsController < ApplicationController
  before_action :authenticate_user!
  def create
    @experience = Experience.find(payment_params[:experience_id])
    if (@experience.user.id != current_user.id)&&(current_user.role != "admin")  #the service provider cannot book their service, admin also cannot book any service
      reservation = Reservation.create(
        experience: experience, 
        user: user,
        delivery_date: Date.strptime(payment_params[:delivery_date], Date::DATE_FORMATS[:us_short_date]),
        delivery_time: payment_params[:delivery_time],
        delivery_first_name: payment_params[:delivery_first_name],
        delivery_last_name: payment_params[:delivery_last_name],
        delivery_address_1: payment_params[:delivery_address_1],
        delivery_address_2: payment_params[:delivery_address_2],
        delivery_city: payment_params[:delivery_city],
        delivery_zip_code: payment_params[:delivery_zip_code],        
        delivery_phone_number: payment_params[:delivery_phone_number],
        delivery_country_code: payment_params[:delivery_country_code],
        status: "submitted"   
      )

      stripe_card = Stripe::Customer.create_source(
        stripe_customer.id,
        { source: payment_params[:stripeToken] }
      )

      payment = Payment.create(
        reservation: reservation,
        quantity: payment_params[:quantity],
        subtotal: Money.from_amount(BigDecimal(payment_params[:subtotal])),
        delivery_fee: Money.from_amount(BigDecimal(payment_params[:delivery_fee])),
        service_fee: Money.from_amount(BigDecimal(payment_params[:service_fee])),
        total: Money.from_amount(BigDecimal(payment_params[:total])),
        stripe_customer_id: @stripe_customer.id,
        stripe_card_id: stripe_card.id
      )
      BookingMailer.with(reservation: reservation).booking_to_confirm.deliver_later
      redirect_to reservation_confirmation_path(reservation)
    else 
      redirect_to root_path
    end
  end

  private

  def payment_params
    params.permit(:stripeToken, :experience_id, :user_id, :delivery_date, :delivery_time, :quantity,
                  :subtotal, :service_fee, :delivery_fee, :total, :delivery_first_name,
                  :delivery_last_name, :delivery_address_1, :delivery_address_2, :delivery_city,
                  :delivery_zip_code, :delivery_phone_number, :delivery_country_code)
  end

  def user
    @user ||= User.find(payment_params[:user_id])
  end

  def experience
    @experience ||= Experience.find(payment_params[:experience_id])
  end

  def stripe_customer
    @stripe_customer ||= if user.stripe_id.blank?
                           customer = Stripe::Customer.create(email: user.email)
                           user.update(stripe_id: customer.id)
                           customer
                         else
                            Stripe::Customer.retrieve(user.stripe_id)
                         end
  end
end