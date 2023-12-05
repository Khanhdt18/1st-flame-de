class AddTermsOfServiceToUsers < ActiveRecord::Migration[7.0]
  def change
    add_column :users, :terms_of_service, :integer, inclusion: [1]
  end
end
