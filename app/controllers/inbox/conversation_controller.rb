# frozen_string_literal: true

module Inbox
  class ConversationController < ApplicationController
    before_action :authenticate_user!

    def new
      @experience = Experience.find(params[:format])
      @service_user = current_user
    end

    def index
      @service_user = current_user
      @conversation = Conversation.find(params[:id])
      @experience = @conversation.experience
    end

    def show
      @users = User.all
      @conversations = Conversation.where(service_user: current_user).or(Conversation.where(service_provider: current_user))
      @conversations = @conversations.order(updated_at: :desc) 
      @service_user = current_user
      @conversation = Conversation.find(params[:id])
      @experience = @conversation.experience
      if (@conversation.messages.last.creator != current_user.id.to_s)
        @conversation.update(
          read: true
        )
        @conversation.messages.last.update(
          read: true
        )
      end
    end

    def create
      @experience = Experience.find(params[:format])
      if (@experience.user.id != current_user.id)
        @conversation = @experience.conversations.create(
          service_user: current_user.id,
          service_provider: @experience.user.id,
          created_at: DateTime.now(),
          updated_at: DateTime.now(),
          read: false,
          last_receiver: @experience.user.id
        )
        @message = @conversation.messages.new(
          creator: current_user.id,
          content: conversation_params[:message][:content],
          created_at: DateTime.now(),
          updated_at: DateTime.now(),
          read: false
        )
        if (@conversation.save && @message.save)
          redirect_to inbox_conversation_path(@conversation) 
        end
      else 
        render "new"
      end
    end

    def update
      @conversations = Conversation.where(service_user: current_user).or(Conversation.where(service_provider: current_user))
      @conversation = Conversation.find(params[:id]) 
      @message = Conversation.find(params[:id]).messages.new(
        creator: current_user.id,
        content: conversation_params[:message][:content],
        created_at: DateTime.now(),
        updated_at: DateTime.now(),
        read: false
      )
      @conversation = Conversation.find(params[:id]).update(
        updated_at: DateTime.now(),
        read: false,
      )
      if (current_user.id.to_s == Conversation.find(params[:id]).service_provider)
        Conversation.find(params[:id]).update(
          last_receiver: Conversation.find(params[:id]).service_user
        )
      else
        Conversation.find(params[:id]).update(
          last_receiver: Conversation.find(params[:id]).service_provider
        )
      end  

      if (Conversation.find(params[:id]).save && @message.save)
        redirect_to inbox_conversation_path(params[:id]) 
      end

    end
    private

    def conversation_params
      params.permit(
        :format, :id, message: [:content] 
      )
    end
  end
end