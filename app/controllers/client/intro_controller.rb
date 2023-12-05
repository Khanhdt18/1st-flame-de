# frozen_string_literal: true

module Client
  class IntroController < ApplicationController
    before_action :authenticate_user!

    def show
      authorize current_user, policy_class: ClientPolicy
      @profile = Profile.find(params[:id])
      authorize @profile
    end

    def update
      @profile = Profile.find(params[:id])
      authorize @profile
      @profile.update(
        language_1: intro_params[:language_1],
        language_2: intro_params[:language_2],
        language_3: intro_params[:language_3],
        intro: intro_params[:intro] 
      )
      redirect_to client_intro_path(@profile)
    end
    def intro_params
      params.permit(
        :language_1, :language_2, :language_3, :intro
      )
    end
  end
end