# frozen_string_literal: true

module Admin
  class ExperiencesController < ApplicationController
    before_action :authenticate_user!

    def index
      authorize current_user, policy_class: AdminPolicy
      @experiences = Experience.where(status: "submitted")
    end

    def new
      authorize current_user, policy_class: AdminPolicy
      @experience = Experience.find(params[:format])
      @experience.update(status: "approved")
      redirect_to admin_experiences_path
    end

    def show
      authorize current_user, policy_class: AdminPolicy
      @experience = Experience.find(params[:id])
     
    end

    def update
      authorize current_user, policy_class: AdminPolicy
      @experience = Experience.find(params[:id])
      @experience.update(status: "declined")
      redirect_to admin_experiences_path
    end

    private

    def experience_params
      params.permit(
        experience: [:name, :headline, :description, :price_cents, :delivery_fee_cents, :service_fee_cents, :images, :support_images_1, :support_images_2, :support_images_3, :support_images_4, :address_1, :address_2, :city,
        :state, :zip_code, :country_code], categories: [:category_1, :category_2, :category_3]
      )
    end
  end
end
