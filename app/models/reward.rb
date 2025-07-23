class Reward < ApplicationRecord
  include ValidationConstants

  has_many :reward_redemptions, dependent: :restrict_with_exception

  validates :name,
    presence: true,
    length: { minimum: MIN_NAME_LENGTH, maximum: MAX_NAME_LENGTH }

  validates :description,
    presence: true,
    length: { maximum: MAX_DESCRIPTION_LENGTH }

  validates :points_cost,
    presence: true,
    numericality: {
      greater_than_or_equal_to: MIN_POINTS_COST,
      only_integer: true
    }

  validates :available, inclusion: { in: [ true, false ] }

  scope :available, -> { where(available: true) }
  scope :unavailable, -> { where(available: false) }
  scope :by_cost, -> { order(:points_cost) }
  scope :affordable_for, ->(user) { where("points_cost <= ?", user.points_balance) }
end
