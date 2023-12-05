class AddDeliveryFeeCentsServiceFeeCentsToExperiences < ActiveRecord::Migration[7.0]
  def change
    add_monetize :experiences, :delivery_fee, amount: { null: true, default: nil }, currency: { null: true, default: nil }
    add_monetize :experiences, :service_fee, amount: { null: true, default: nil }, currency: { null: true, default: nil }
  end
end
