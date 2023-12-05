require "rails_helper"

RSpec.describe "Client::Payments", type: :request do
  let(:user) { create(:user, role: "client") }
  let(:experience) { create(:experience, user: user) }
  let(:reservations) { create_list(:reservation, 3, experience: experience) }
  let(:payments) do
    reservations.map do |reservation|
      create(:payment, reservation: reservation)
    end
  end

  before { sign_in user }

  describe "GET index" do
    it "succeeds" do
      get payments_path
      expect(response).to be_successful
    end
  end
end