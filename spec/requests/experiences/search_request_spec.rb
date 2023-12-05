require "rails_helper"

RSpec.describe "Experiences::Search", type: :request do
  let(:experiences) { create_list(:experience, 3) }

  describe "GET index" do
    it "succeeds" do
      get experiences_search_path
      expect(response).to be_successful
    end
  end
end