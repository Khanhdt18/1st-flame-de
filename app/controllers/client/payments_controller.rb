# frozen_string_literal: true

module Client
  class PaymentsController < ApplicationController
    before_action :authenticate_user!
    def index
      authorize current_user, policy_class: ClientPolicy
      @payments = current_user.receiving_payments
    end
    
    def new
      authorize current_user, policy_class: ClientPolicy
      @reservation = Reservation.find(params[:format])
      @payment = @reservation.payment
    end

    def create
      @reservation = Reservation.find(params[:format])
      @payment = @reservation.payment
      @charge = Stripe::Charge.create(
        amount: Money.from_amount(BigDecimal(@payment.total.to_s)).cents,
        currency: "eur",
        customer: @payment.stripe_customer_id,
        source: @payment.stripe_card_id
      )
      if @charge.save
        reservation = @reservation.update(
          status: "confirmed"
        )
        payment = @reservation.payment.update(
          stripe_charge_id: @charge.id
        )
        notification = Notification.create(
          content: "#{@reservation.user.full_name} just confirmed your order of #{@reservation.experience.name}.",
          read: false,
          receiver: @reservation.user.id.to_s,
          notification_type: "Order confirmation",
          link: payments_path
        )
        BookingMailer.with(reservation: Reservation.find(params[:format])).booking_confirmation.deliver_later
        redirect_to client_payments_path(current_user)
      end
    end
    def update
      @reservation = Reservation.find(params[:id])
      @payment = @reservation.payment
      reservation = @reservation.update(
        status: "declined"
      )
      BookingMailer.with(reservation: Reservation.find(params[:id])).booking_to_decline.deliver_later
      redirect_to client_payments_path(current_user)
    end
  end
end