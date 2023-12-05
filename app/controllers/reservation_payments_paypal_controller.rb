# frozen_string_literal: true

class ReservationPaymentsPaypalController < ApplicationController
  before_action :authenticate_user!, except: [:notify]

  def create
    @reservation = Reservation.create(
      experience_id: payment_params[:experience_id], 
      user_id: payment_params[:user_id],
      delivery_date: Date.strptime(payment_params[:delivery_date], Date::DATE_FORMATS[:us_short_date]),
      delivery_time: payment_params[:delivery_time],
      delivery_first_name: payment_params[:delivery_first_name],
      delivery_last_name: payment_params[:delivery_last_name],
      delivery_address_1: payment_params[:delivery_address_1],
      delivery_address_2: payment_params[:delivery_address_2],
      delivery_city: payment_params[:delivery_city],
      delivery_zip_code: payment_params[:delivery_zip_code],        
      delivery_phone_number: payment_params[:delivery_phone_number],
      delivery_country_code: payment_params[:delivery_country_code]       
    )

    @reservation.save!

    payment = Payment.create(
      reservation: @reservation,
      quantity: payment_params[:quantity],
      subtotal: payment_params[:subtotal],
      delivery_fee: payment_params[:delivery_fee],
      service_fee: payment_params[:service_fee],
      total: payment_params[:total],
    )

    if @reservation.save
      # send request to paypal
      values = {
        business: "sb-xfg4725380594@business.example.com",
        cmd: "_xclick",
        upload: 1,
        notify_url: "5de9-86-56-78-129.ngrok-free.app" + reservation_payments_paypal_notify_path,
        amount: payment_params[:total],
        item_name: experience.name,
        item_number: @reservation.id,
        return:"https://5de9-86-56-78-129.ngrok-free.app/reservation_confirmations/" +  (@reservation.id).to_s
      }
      redirect_to "https://www.sandbox.paypal.com/cgi-bin/webscr?" + values.to_query, allow_other_host: true
    else 
      redirect_to root_path, alert: "Oops, something went wrong..."
    end
  end

  protect_from_forgery except: [:notify]
  def notify
    params.permit!
    status = params[:payment_status]
    reservation = Reservation.find(params[:item_number])
    payment = reservation.payment

    if status = "Completed"
      
    else
      reservation.destroy
      payment.destroy
    end
    
  end

  private

  def payment_params
    params.permit(:authenticity_token, :experience_id, :user_id, :delivery_date, :delivery_time, :quantity,
                  :subtotal, :service_fee, :delivery_fee, :total, :delivery_first_name,
                  :delivery_last_name, :delivery_address_1, :delivery_address_2, :delivery_city,
                  :delivery_zip_code, :delivery_phone_number, :delivery_country_code, :payment_status, :item_number)
  end

  def user
    @user ||= User.find(payment_params[:user_id])
  end

  def experience
    @experience ||= Experience.find(payment_params[:experience_id])
  end

end