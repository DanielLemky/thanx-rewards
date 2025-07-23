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
      @user.with_lock do
        @user.reload

        unless @reward.available?
          return Result.new(success: false, error: "Reward is not available")
        end

        unless @user.sufficient_balance?(@reward.points_cost)
          return Result.new(success: false, error: "Insufficient points")
        end

        @user.deduct_points!(@reward.points_cost)

        redemption = RewardRedemption.create!(
          user: @user,
          reward: @reward,
          points_spent: @reward.points_cost,
          redeemed_at: Time.current
        )

        Result.new(success: true, redemption: redemption)
      end
    end
  rescue InsufficientPointsError => e
    Result.new(success: false, error: e.message)
  rescue ActiveRecord::RecordInvalid => e
    Result.new(success: false, error: e.message)
  rescue StandardError => e
    Result.new(success: false, error: "An error occurred during redemption")
  end

  private

  attr_reader :user, :reward
end
