require 'rails_helper'

RSpec.describe Reservation, type: :model do
  it { should belong_to :experience }
  it { should belong_to :user }
  it { should have_one(:payment).dependent(:destroy) }

  it { should validate_presence_of :delivery_date }
  it { should validate_presence_of :delivery_time }
end
