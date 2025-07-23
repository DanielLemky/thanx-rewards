class RewardRedemptionService
  class Result
    attr_reader :success, :redemption, :error

    def initialize(success:, redemption: nil, error: nil)
      @success = success
      @redemption = redemption
      @error = error
    end

    def success?
      @success
    end

    def failure?
      !@success
    end
  end

  def self.redeem(user:, reward:)
    new(user: user, reward: reward).redeem
  end

  def initialize(user:, reward:)
    @user = user
    @reward = reward
  end

  def redeem
    ActiveRecord::Base.transaction do
      user.with_lock do
        user.reload

        return failure_result("This reward is currently unavailable.") unless reward.available?
        return failure_result("Insufficient points. You need #{reward.points_cost} points but only have #{user.points_balance}.") unless user.sufficient_balance?(reward.points_cost)

        user.deduct_points!(reward.points_cost)

        reward_redemption = RewardRedemption.create!(
          user: user,
          reward: reward,
          points_spent: reward.points_cost,
          redeemed_at: Time.current
        )

        success_result(reward_redemption)
      end
    end
  rescue InsufficientPointsError => exception
    failure_result(exception.message)
  rescue ActiveRecord::RecordInvalid => exception
    failure_result(exception.message)
  rescue StandardError => exception
    Rails.logger.error "Redemption service error: #{exception.message}"
    failure_result("An error occurred during redemption")
  end

  private

  attr_reader :user, :reward

  def success_result(redemption)
    Result.new(success: true, redemption: redemption)
  end

  def failure_result(error_message)
    Result.new(success: false, error: error_message)
  end
end
