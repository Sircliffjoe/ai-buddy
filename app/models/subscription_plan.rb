class SubscriptionPlan < ApplicationRecord
  has_many :subscriptions
  validates :name, :price_cents, :identifier, presence: true
end
