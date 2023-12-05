# frozen_string_literal: true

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