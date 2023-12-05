# frozen_string_literal: true

class PaymentsController < ApplicationController
  before_action :authenticate_user!

  def index
    @payments = current_user.payments.includes(reservation: :experience)
    @reservations = current_user.reservations
  end
end