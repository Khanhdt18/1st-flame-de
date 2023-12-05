# frozen_string_literal: true

module Inbox
  class InboxController < ApplicationController
    before_action :authenticate_user!

    def index
      @users = User.all
      @conversations = Conversation.where(service_user: current_user).or(Conversation.where(service_provider: current_user))
      @conversations = @conversations.order(updated_at: :desc) 
    end
  end
end