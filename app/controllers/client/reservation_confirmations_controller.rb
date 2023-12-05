module Client
  class ReservationConfirmationsController < ApplicationController
    before_action :authenticate_user!
    def show
      @reservation = Reservation.find(params[:id])
      @payment = @reservation.payment
    end
  end
end