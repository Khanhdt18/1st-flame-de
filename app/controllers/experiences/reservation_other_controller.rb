module Experiences
  class ReservationOtherController < ApplicationController
    before_action :authenticate_user!
    def new
      @experience = Experience.find(params[:experience_id])
      @reservation = @experience.reservations.new
      @delivery_date = new_reservation_other_params[:delivery_date]
      @delivery_time = new_reservation_other_params[:delivery_time]
      @quantity = new_reservation_other_params[:quantity]    
      @subtotal = new_reservation_other_params[:subtotal]
      @service_fee = new_reservation_other_params[:service_fee]
      @delivery_fee = new_reservation_other_params[:delivery_fee]
      @total = new_reservation_other_params[:total]
      @delivery_first_name = new_reservation_other_params[:delivery_first_name]
      @delivery_address_1 = new_reservation_other_params[:delivery_address_1]
      @delivery_address_2 = new_reservation_other_params[:delivery_address_2]
      @delivery_city = new_reservation_other_params[:delivery_city]
      @delivery_zip_code = new_reservation_other_params[:delivery_zip_code]
      @delivery_phone_number = new_reservation_other_params[:delivery_phone_number]
    end

    private 

    def new_reservation_other_params
      params.permit(:delivery_date, :delivery_time, :experience_id, :price, :quantity, :subtotal, :service_fee, :delivery_fee, :total,
                    :delivery_first_name, :delivery_last_name, :delivery_address_1, :delivery_address_2, :delivery_city, :delivery_zip_code,
                    :delivery_phone_number )
    end
  end
end
