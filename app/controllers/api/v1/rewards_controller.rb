class Api::V1::RewardsController < Api::V1::BaseController
  def index
    rewards = Reward.available.order(:points_cost)

    render_success(
      rewards.map do |reward|
        {
          id: reward.id,
          name: reward.name,
          description: reward.description,
          points_cost: reward.points_cost,
          available: reward.available,
          sufficient_balance: current_user.sufficient_balance?(reward.points_cost)
        }
      end
    )
  end
end
