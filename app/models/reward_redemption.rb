class RewardRedemption < ApplicationRecord
  belongs_to :user
  belongs_to :reward

  validates :points_spent, presence: true, numericality: { greater_than: 0 }
  validates :redeemed_at, presence: true

  scope :recent, -> { order(redeemed_at: :desc) }
  scope :for_user, ->(user) { where(user: user) }
end
