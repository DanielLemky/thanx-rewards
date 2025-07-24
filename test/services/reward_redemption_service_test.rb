require "test_helper"

class RewardRedemptionServiceTest < ActiveSupport::TestCase
  def setup
    @user = users(:valid_user)
    @reward = rewards(:valid_reward)
    @expensive_reward = rewards(:expensive_reward)
    @unavailable_reward = rewards(:unavailable_reward)
    @high_points_user = users(:high_points_user)
    @zero_points_user = users(:zero_points_user)
  end

  # Result object tests
  test "Result of success should return true when initialized with success: true" do
    result = RewardRedemptionService::Result.new(success: true)
    assert result.success?
  end

  test "Result of failure should return true when initialized with success: false" do
    result = RewardRedemptionService::Result.new(success: false)
    assert result.failure?
  end

  test "Result should store redemption when provided" do
    redemption = reward_redemptions(:valid_redemption)
    result = RewardRedemptionService::Result.new(success: true, redemption: redemption)
    assert_equal redemption, result.redemption
  end

  test "Result should store error message when provided" do
    error_message = "Something went wrong"
    result = RewardRedemptionService::Result.new(success: false, error: error_message)
    assert_equal error_message, result.error
  end

  # Successful redemption
  test "should return success result when redemption succeeds" do
    result = RewardRedemptionService.redeem(user: @user, reward: @reward)
    assert result.success?
  end

  test "should return redemption object when redemption succeeds" do
    result = RewardRedemptionService.redeem(user: @user, reward: @reward)
    assert_instance_of RewardRedemption, result.redemption
  end

  test "should not return error when redemption succeeds" do
    result = RewardRedemptionService.redeem(user: @user, reward: @reward)
    assert_nil result.error
  end

  test "should deduct points from user when redemption succeeds" do
    initial_balance = @user.points_balance
    RewardRedemptionService.redeem(user: @user, reward: @reward)
    @user.reload
    assert_equal initial_balance - @reward.points_cost, @user.points_balance
  end

  test "should create redemption record when redemption succeeds" do
    initial_count = RewardRedemption.count
    RewardRedemptionService.redeem(user: @user, reward: @reward)

    assert_equal initial_count + 1, RewardRedemption.count
  end

  test "should create redemption with correct user and reward" do
    result = RewardRedemptionService.redeem(user: @user, reward: @reward)
    redemption = result.redemption

    assert_equal @user, redemption.user
    assert_equal @reward, redemption.reward
  end

  test "should create redemption with correct points spent" do
    result = RewardRedemptionService.redeem(user: @user, reward: @reward)
    redemption = result.redemption

    assert_equal @reward.points_cost, redemption.points_spent
  end

  test "should set redeemed_at timestamp when creating redemption" do
    result = RewardRedemptionService.redeem(user: @user, reward: @reward)
    redemption = result.redemption

    assert_not_nil redemption.redeemed_at
  end

  test "should work with class method" do
    result = RewardRedemptionService.redeem(user: @high_points_user, reward: @expensive_reward)
    assert result.success?
  end

  test "should work with instance method" do
    service = RewardRedemptionService.new(user: @high_points_user, reward: @expensive_reward)
    result = service.redeem
    assert result.success?
  end

  # Unavailable reward failure tests
  test "should return failure when reward is unavailable" do
    result = RewardRedemptionService.redeem(user: @user, reward: @unavailable_reward)
    assert result.failure?
  end

  test "should return correct error message when reward is unavailable" do
    result = RewardRedemptionService.redeem(user: @user, reward: @unavailable_reward)
    assert_equal "This reward is currently unavailable.", result.error
  end

  test "should not deduct points when reward is unavailable" do
    initial_balance = @user.points_balance
    RewardRedemptionService.redeem(user: @user, reward: @unavailable_reward)
    @user.reload
    assert_equal initial_balance, @user.points_balance
  end

  test "should not create redemption when reward is unavailable" do
    initial_count = RewardRedemption.count
    RewardRedemptionService.redeem(user: @user, reward: @unavailable_reward)
    assert_equal initial_count, RewardRedemption.count
  end

  # Insufficient points failure tests
  test "should return failure when user has insufficient points" do
    result = RewardRedemptionService.redeem(user: @zero_points_user, reward: @reward)
    assert result.failure?
  end

  test "should return correct error message when user has insufficient points" do
    result = RewardRedemptionService.redeem(user: @zero_points_user, reward: @reward)
    expected_error = "Insufficient points. You need #{@reward.points_cost} points but only have #{@zero_points_user.points_balance}."
    assert_equal expected_error, result.error
  end

  test "should not deduct points when user has insufficient points" do
    initial_balance = @zero_points_user.points_balance
    RewardRedemptionService.redeem(user: @zero_points_user, reward: @reward)
    @zero_points_user.reload
    assert_equal initial_balance, @zero_points_user.points_balance
  end

  test "should not create redemption when user has insufficient points" do
    initial_count = RewardRedemption.count
    RewardRedemptionService.redeem(user: @zero_points_user, reward: @reward)
    assert_equal initial_count, RewardRedemption.count
  end

  # Exception handling tests
  test "should return failure when InsufficientPointsError is raised" do
    mock_user_deduct_points_failure(@user, "Not enough points")
    result = RewardRedemptionService.redeem(user: @user, reward: @reward)
    assert result.failure?
  end

  test "should return correct error message when InsufficientPointsError is raised" do
    mock_user_deduct_points_failure(@user, "Not enough points")
    result = RewardRedemptionService.redeem(user: @user, reward: @reward)

    assert_equal "Not enough points", result.error
  end

  test "should return failure when ActiveRecord::RecordInvalid is raised" do
    mock_reward_invalid(@reward)
    result = RewardRedemptionService.redeem(user: @user, reward: @reward)
    assert result.failure?
  end

  test "should return generic error message when unexpected error occurs" do
    mock_user_unexpected_error(@user, "Database connection lost")
    result = RewardRedemptionService.redeem(user: @user, reward: @reward)
    assert_equal "An error occurred during redemption", result.error
  end

  # Transaction rollback tests
  test "should not deduct points when transaction rolls back due to deduct_points failure" do
    initial_balance = @user.points_balance
    mock_user_deduct_points_failure(@user, "Simulated failure")
    RewardRedemptionService.redeem(user: @user, reward: @reward)
    @user.reload
    assert_equal initial_balance, @user.points_balance
  end

  test "should not create redemption when transaction rolls back due to deduct_points failure" do
    initial_count = RewardRedemption.count
    mock_user_deduct_points_failure(@user, "Simulated failure")
    RewardRedemptionService.redeem(user: @user, reward: @reward)
    assert_equal initial_count, RewardRedemption.count
  end

  test "should not deduct points when transaction rolls back due to redemption creation failure" do
    initial_balance = @user.points_balance
    with_mocked_redemption_creation_failure do
      RewardRedemptionService.redeem(user: @user, reward: @reward)
    end
    @user.reload
    assert_equal initial_balance, @user.points_balance
  end

  test "should not create redemption when transaction rolls back due to redemption creation failure" do
    initial_count = RewardRedemption.count
    with_mocked_redemption_creation_failure do
      RewardRedemptionService.redeem(user: @user, reward: @reward)
    end
    assert_equal initial_count, RewardRedemption.count
  end

  # Concurrency tests
  test "should allow only one successful redemption when multiple threads compete" do
    @user.update!(points_balance: @reward.points_cost)
    results = run_concurrent_redemptions(@user, @reward, 5)
    successful_results = results.select(&:success?)
    assert_equal 1, successful_results.count
  end

  test "should have zero points remaining after concurrent redemption attempts" do
    @user.update!(points_balance: @reward.points_cost)
    run_concurrent_redemptions(@user, @reward, 5)
    @user.reload
    assert_equal 0, @user.points_balance
  end

  # User data reloading tests
  test "should use current user balance even when modified outside transaction" do
    @user.points_balance
    @user.update_column(:points_balance, @user.points_balance + 1000)
    result = RewardRedemptionService.redeem(user: @user, reward: @reward)
    assert result.success?
  end

  test "should deduct from updated balance when user balance modified outside transaction" do
    original_balance = @user.points_balance
    @user.update_column(:points_balance, @user.points_balance + 1000)
    RewardRedemptionService.redeem(user: @user, reward: @reward)
    @user.reload
    expected_balance = (original_balance + 1000) - @reward.points_cost
    assert_equal expected_balance, @user.points_balance
  end

  # Timestamp tests
  test "should set redeemed_at to current time" do
    freeze_time = Time.current
    travel_to freeze_time do
      result = RewardRedemptionService.redeem(user: @user, reward: @reward)
      assert_in_delta freeze_time.to_i, result.redemption.redeemed_at.to_i, 1
    end
  end

  # Nil parameter tests
  test "should return failure when user is nil" do
    result = RewardRedemptionService.redeem(user: nil, reward: @reward)
    assert result.failure?
  end

  test "should return failure when reward is nil" do
    result = RewardRedemptionService.redeem(user: @user, reward: nil)
    assert result.failure?
  end

  private

  def mock_user_deduct_points_failure(user, error_message)
    user.define_singleton_method(:deduct_points!) do |amount|
      raise InsufficientPointsError, error_message
    end
  end

  def mock_user_unexpected_error(user, error_message)
    user.define_singleton_method(:deduct_points!) do |amount|
      raise StandardError, error_message
    end
  end

  def mock_reward_invalid(reward)
    reward.define_singleton_method(:points_cost) { nil }
  end

  def with_mocked_redemption_creation_failure
    original_create = RewardRedemption.method(:create!)
    RewardRedemption.define_singleton_method(:create!) do |*args|
      raise ActiveRecord::RecordInvalid.new(RewardRedemption.new)
    end

    begin
      yield
    ensure
      RewardRedemption.define_singleton_method(:create!, original_create)
    end
  end

  def run_concurrent_redemptions(user, reward, thread_count)
    threads = []
    results = []

    thread_count.times do
      threads << Thread.new do
        results << RewardRedemptionService.redeem(user: user, reward: reward)
      end
    end

    threads.each(&:join)
    results
  end
end
