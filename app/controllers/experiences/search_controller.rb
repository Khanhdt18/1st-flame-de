module Experiences
  class SearchController < ApplicationController
    def index
      @experiences = Experience.all
      if search_params[:city].present?
        @experiences = @experiences.city(search_params[:city])
      end

      if search_params[:country_code].present?
        @experiences = @experiences.country_code(search_params[:country_code]) 
      end
      
      experiences_without_reservations = @experiences.includes(:reservations).select { |experience| experience.reservations.size.zero? }
      if search_params[:delivery_date] && search_params[:delivery_time]
        @experiences = @experiences.after_delivery_date_and_time(search_params[:delivery_date], search_params[:delivery_time])
      end

      @experiences = Experience.where(id: experiences_without_reservations.map(&:id) + @experiences.ids)
    end

    private

    def search_params
      params.permit(:city, :country_code, :delivery_date, :delivery_time)
    end
  end
end