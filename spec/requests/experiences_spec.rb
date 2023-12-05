require "rails_helper"

RSpec.describe "Experiences", type: :request do
  describe "GET show" do
    let(:experience) { create(:experience) }


    it "succeeds" do
      get experience_path(experience)
      expect(response).to be_successful
    end
  end
end
