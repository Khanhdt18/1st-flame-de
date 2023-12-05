# frozen_string_literal: true

class ClientizeController < ApplicationController
  before_action :authenticate_user!
  def update
    user = User.find(params[:user_id])
    user.clientize!
    redirect_to client_dashboard_path
  end
end