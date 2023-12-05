require "rails_helper"

RSpec.describe "Client::Experiences", type: :request do
  let(:user) { create(:user, role: "client") }
  let(:experience) { create(:experience, user: user) }

  before { sign_in user }
  describe "GET new" do
    it "succeeds" do
      get new_client_experience_path
      expect(response).to be_successful
    end
  end
  describe "POST create" do
    context "valid params" do
      it "succeeds and creates a new experience" do
        expect do
          post client_experiences_path, params: {
            experience: {
              name: "new experience name",
              headline: "headline",
              description: "description",
              address_1: "address_1",
              address_2: "address_2",
              city: "Berlin",
              state: "Berlin",
              zip_code: "2",
              country_code: "US"
            }
          }
        end.to change { Experience.count }.by(1)
        expect(response).to be_redirect
      end
    end

    context "invalid params" do
      it "fails and does not creates a new experience" do
        expect do
          post client_experiences_path, params: {
            experience: {
              name: "new experience name",
            }
          }
        end.not_to change { Experience.count }
        expect(response).to be_successful
      end
    end
  end
end