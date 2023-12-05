# frozen_string_literal: true

module Client
  class DashboardController < ApplicationController
    before_action :authenticate_user!

    def index
      authorize current_user, policy_class: ClientPolicy
      @experiences = current_user.experiences
    end
  end
end