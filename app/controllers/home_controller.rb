class HomeController < ApplicationController
  def index
    @experiences = Experience.where(status: "approved")
  end
end
