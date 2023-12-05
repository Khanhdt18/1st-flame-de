class NotificationsController < ApplicationController
  before_action :authenticate_user!

  def show
    @notifications = Notification.where(receiver: current_user.id.to_s).order(created_at: :desc)
  end
  def update
    @notification = Notification.find(params[:id])
    @notification = @notification.update(
      read: "true"
    )
    redirect_to Notification.find(params[:id]).link
  end
end
