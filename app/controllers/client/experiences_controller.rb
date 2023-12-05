# frozen_string_literal: true

module Client
  class ExperiencesController < ApplicationController
    before_action :authenticate_user!

    def show
      authorize current_user, policy_class: ClientPolicy
      @experience = Experience.find(params[:id])
    end

    def update
      authorize current_user, policy_class: ClientPolicy
      @experience = Experience.find(params[:id])
      @experience.update(experience_params[:experience])
      @category = @experience.categories.update(experience_params[:categories]) 
      redirect_to experience_path(@experience)
    end

    def new
      authorize current_user, policy_class: ClientPolicy
      @experience = Experience.new(user: current_user)
      @category = @experience.categories.new(experience_params[:categories])
    end

    def create
      authorize current_user, policy_class: ClientPolicy
      @experience = current_user.experiences.new(experience_params[:experience])
      @experience.update(status: "submitted")
      @category = @experience.categories.new(experience_params[:categories])
      if (@experience.save && @category.save)
        redirect_to client_dashboard_path 
      else
        render :new
      end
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