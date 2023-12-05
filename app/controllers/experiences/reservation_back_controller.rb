module Experiences
  class ReservationBackController < ApplicationController
    before_action :authenticate_user!
    def new
      @experience_id = new_reservation_back_params[:experience_id]
      @experience = Experience.find(@experience_id)
      @reservation = @experience.reservations.new
      @delivery_date = new_reservation_back_params[:delivery_date]
      @delivery_time = new_reservation_back_params[:delivery_time]
      @quantity = new_reservation_back_params[:quantity] 
      @subtotal = new_reservation_back_params[:subtotal]
      @service_fee = new_reservation_back_params[:service_fee]
      @delivery_fee = new_reservation_back_params[:delivery_fee]
      @total = new_reservation_back_params[:total]
    end

    private 

    def new_reservation_back_params
      params.permit(:delivery_date, :delivery_time, :experience_id, :price, :quantity, :subtotal, :service_fee, :delivery_fee, :total, :experience_id)
    end
  end
end
