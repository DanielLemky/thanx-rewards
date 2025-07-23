class RewardRedemption < ApplicationRecord
  include ValidationConstants

  belongs_to :user
  belongs_to :reward

  validates :points_spent,
    presence: true,
    numericality: {
      greater_than: 0,
      only_integer: true
    }

  validates :redeemed_at, presence: true

  validate :points_spent_matches_reward_cost
  validate :user_had_sufficient_balance_at_redemption

  before_validation :set_redeemed_at, on: :create

  scope :recent, -> { order(redeemed_at: :desc) }
  scope :for_user, ->(user) { where(user: user) }
  scope :this_month, -> { where(redeemed_at: Time.current.beginning_of_month..Time.current.end_of_month) }
  scope :by_points_spent, -> { order(:points_spent) }

  private

  def set_redeemed_at
    self.redeemed_at ||= Time.current
  end

  def points_spent_matches_reward_cost
    return unless reward && points_spent

    unless points_spent == reward.points_cost
      errors.add(:points_spent, "must match the reward cost")
    end
  end

  def user_had_sufficient_balance_at_redemption
    return unless user && points_spent
    return if user.points_balance >= 0

    # This is a sanity check. The service should prevent this.
    errors.add(:base, "User must have sufficient balance for redemption")
  end
end
