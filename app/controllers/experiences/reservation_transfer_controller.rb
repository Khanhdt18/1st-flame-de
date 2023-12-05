module Experiences
  class ReservationTransferController < ApplicationController
    before_action :authenticate_user!
    def new
      @experience_id = new_reservation_params[:experience_id]
      @experience = Experience.find(@experience_id)
      @reservation = @experience.reservations.new
      @delivery_date = new_reservation_params[:delivery_date]
      @delivery_time = new_reservation_params[:delivery_time]
      @quantity = new_reservation_params[:quantity] 
      @subtotal = new_reservation_params[:subtotal]
      @service_fee = new_reservation_params[:service_fee]
      @delivery_fee = new_reservation_params[:delivery_fee]
      @total = new_reservation_params[:total]
    end

    private 

    def new_reservation_params
       params.permit(:delivery_date, :delivery_time, :experience_id, :price, :quantity, :subtotal, :service_fee, :delivery_fee, :total)
    end
  end

  class DeliveryDetailsController < ApplicationController
    before_action :authenticate_user!
    def show
      @delivery_detail = current_user.delivery_detail
      authorize @delivery_detail
    end
    def update
      @delivery_detail = DeliveryDetail.find(params[:id])
      authorize @delivery_detail 
      @delivery_detail.update(delivery_detail_params)
    end
  
    private
  
    def delivery_detail_params
      params.require(:delivery_detail).permit(
        :delivery_first_name, :delivery_last_name, :delivery_address_1, :delivery_address_2, :delivery_city,
        :delivery_zip_code, :delivery_phone_number, :delivery_country_code,
      )
    end
  end
end
