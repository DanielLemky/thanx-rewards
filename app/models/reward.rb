class Reward < ApplicationRecord
  has_many :reward_redemptions, dependent: :restrict_with_exception

  validates :name, presence: true
  validates :points_cost, presence: true, numericality: { greater_than: 0 }
  validates :available, inclusion: { in: [ true, false ] }

  scope :available, -> { where(available: true) }
  scope :affordable_for, ->(points) { where("points_cost <= ?", points) }
end
