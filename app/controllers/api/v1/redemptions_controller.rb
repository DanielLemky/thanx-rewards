class Api::V1::RedemptionsController < Api::V1::BaseController
  def index
    redemptions = current_user.reward_redemptions.includes(:reward).recent

    render_success(
      redemptions.map do |redemption|
        {
          id: redemption.id,
          reward: {
            id: redemption.reward.id,
            name: redemption.reward.name,
            description: redemption.reward.description
          },
          points_spent: redemption.points_spent,
          redeemed_at: redemption.redeemed_at.iso8601
        }
      end
    )
  end

  def create
    reward = Reward.find_by(id: redemption_params[:reward_id])

    unless reward
      return render_error("Reward not found", :not_found)
    end

    result = RewardRedemptionService.redeem(user: current_user, reward: reward)

    if result.success?
      current_user.reload

      render_success({
        id: result.redemption.id,
        reward: {
          id: result.redemption.reward.id,
          name: result.redemption.reward.name,
          description: result.redemption.reward.description
        },
        points_spent: result.redemption.points_spent,
        redeemed_at: result.redemption.redeemed_at.iso8601,
        user_points_balance: current_user.points_balance
      }, :created)
    else
      render_error(result.error)
    end
  end

  private

  def redemption_params
    params.require(:redemption).permit(:reward_id)
  end
end
