# frozen_string_literal: true

module Client
  class CalendarController < ApplicationController
    before_action :authenticate_user!
    
    def new
      authorize current_user, policy_class: ClientPolicy
      @unavailable_date = unavailable_date_params[:unavailable_date]
      @future_reservations = current_user.reservations.future_reservations
    end 
    def show
      authorize current_user, policy_class: ClientPolicy
      @future_reservations = current_user.reservations.future_reservations
    end

    def create
      authorize current_user, policy_class: ClientPolicy
      @future_reservations = current_user.reservations.future_reservations
      @unavailable_date = current_user.unavailable_dates.create(
        unavailable_date: Date.strptime(unavailable_date_params[:unavailable_date], Date::DATE_FORMATS[:us_short_date])
      )
      redirect_to client_calendar_path(current_user.id)
    end

    def unavailable_date_params
      params.permit(:unavailable_date)
    end
  end
end