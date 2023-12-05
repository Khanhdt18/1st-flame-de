require "rails_helper"

RSpec.describe "Clientize", type: :request do
  let(:user) { create(:user) }

  before { sign_in user }

  describe "PUT update" do
    it "turns to the user into a host" do
      put clientize_path(user_id: user.id)
      expect(user.reload.client?).to be true
    end
  end
end