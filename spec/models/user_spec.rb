require 'rails_helper'

RSpec.describe User, type: :model do
  it { should have_one(:profile).dependent(:destroy) }
  it { should have_many(:favorites).dependent(:destroy) }
  it { should have_many(:favorited_experiences).through(:favorites).source(:experience) }
  it { should have_many(:reservations).dependent(:destroy) }
  it { should have_many(:payments).through(:reservations) }
  it { should have_many(:reserved_experiences).through(:reservations).source(:experience) }
  it { should have_many(:reviews).dependent(:destroy) }
  it { should have_many(:experiences).dependent(:destroy) }
  it { should have_many(:receiving_payments).through(:experiences).source(:payments) }  
end
