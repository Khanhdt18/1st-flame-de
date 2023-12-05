module Experiences
  class ReservationsController < ApplicationController
    before_action :authenticate_user!
    def new
      @experience = Experience.find(params[:experience_id])
      @reservation = @experience.reservations.new
      @delivery_date = new_reservation_params[:delivery_date]
      @delivery_time = new_reservation_params[:delivery_time]
      @quantity = new_reservation_params[:quantity]
      @subtotal = new_reservation_params[:subtotal]
      @service_fee = new_reservation_params[:service_fee]
      @delivery_fee = new_reservation_params[:delivery_fee]
      @total = new_reservation_params[:total]
      @price = new_reservation_params[:price] 

    end

    private 

    def new_reservation_params
      params.permit(:delivery_date, :delivery_time, :experience_id, :price, :quantity, :subtotal, :service_fee, :delivery_fee, :total)
    end
  end
end
