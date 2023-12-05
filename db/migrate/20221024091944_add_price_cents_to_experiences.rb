class AddPriceCentsToExperiences < ActiveRecord::Migration[7.0]
  def change
    add_monetize :experiences, :price, amount: { null: true, default: nil }, currency: { null: true, default: nil }
  end
end
