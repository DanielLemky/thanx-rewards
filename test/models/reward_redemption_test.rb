require "test_helper"

class RewardRedemptionTest < ActiveSupport::TestCase
  def setup
    @valid_redemption = reward_redemptions(:valid_redemption)
    @another_redemption = reward_redemptions(:another_redemption)
    @user = users(:valid_user)
    @reward = rewards(:valid_reward)
    @valid_params = {
      user: @user,
      reward: @reward,
      points_spent: @reward.points_cost
    }
  end

  test "should be valid with valid attributes" do
    assert @valid_redemption.valid?
  end

  test "should be invalid when user is missing" do
    redemption = RewardRedemption.new(@valid_params.except(:user))
    assert_not redemption.valid?
  end

  test "should show correct error message when user is missing" do
    redemption = RewardRedemption.new(@valid_params.except(:user))
    redemption.valid?
    assert_includes redemption.errors[:user], "must exist"
  end

  test "should be invalid when reward is missing" do
    redemption = RewardRedemption.new(@valid_params.except(:reward))
    assert_not redemption.valid?
  end

  test "should show correct error message when reward is missing" do
    redemption = RewardRedemption.new(@valid_params.except(:reward))
    redemption.valid?
    assert_includes redemption.errors[:reward], "must exist"
  end

  test "should be invalid when points_spent is missing" do
    redemption = RewardRedemption.new(@valid_params.except(:points_spent))
    assert_not redemption.valid?
  end

  test "should show correct error message when points_spent is missing" do
    redemption = RewardRedemption.new(@valid_params.except(:points_spent))
    redemption.valid?
    assert_includes redemption.errors[:points_spent], "can't be blank"
  end

  test "should be invalid when points_spent is zero" do
    redemption = RewardRedemption.new(@valid_params.merge(points_spent: 0))
    assert_not redemption.valid?
  end

  test "should show correct error message when points_spent is zero" do
    redemption = RewardRedemption.new(@valid_params.merge(points_spent: 0))
    redemption.valid?
    assert_includes redemption.errors[:points_spent], "must be greater than 0"
  end

  test "should be invalid when points_spent is negative" do
    redemption = RewardRedemption.new(@valid_params.merge(points_spent: -10))
    assert_not redemption.valid?
  end

  test "should show correct error message when points_spent is negative" do
    redemption = RewardRedemption.new(@valid_params.merge(points_spent: -10))
    redemption.valid?
    assert_includes redemption.errors[:points_spent], "must be greater than 0"
  end

  test "should be invalid when points_spent is not numeric" do
    redemption = RewardRedemption.new(@valid_params.merge(points_spent: "invalid"))
    assert_not redemption.valid?
  end

  test "should show correct error message when points_spent is not numeric" do
    redemption = RewardRedemption.new(@valid_params.merge(points_spent: "invalid"))
    redemption.valid?
    assert_includes redemption.errors[:points_spent], "is not a number"
  end

  test "should be invalid when points_spent does not match reward cost" do
    redemption = RewardRedemption.new(@valid_params.merge(points_spent: 999))
    assert_not redemption.valid?
  end

  test "should show correct error message when points_spent does not match reward cost" do
    redemption = RewardRedemption.new(@valid_params.merge(points_spent: 999))
    redemption.valid?
    assert_includes redemption.errors[:points_spent], "must match the reward cost"
  end

  test "should be valid when points_spent matches reward cost" do
    redemption = RewardRedemption.new(@valid_params)
    redemption.valid?
    assert redemption.valid?
  end

  test "should be invalid when user has insufficient balance" do
    low_balance_user = users(:zero_points_user)
    low_balance_user.points_balance = -10
    redemption = RewardRedemption.new(@valid_params.merge(user: low_balance_user))
    assert_not redemption.valid?
  end

  test "should show correct error message when user has insufficient balance" do
    low_balance_user = users(:zero_points_user)
    low_balance_user.points_balance = -10
    redemption = RewardRedemption.new(@valid_params.merge(user: low_balance_user))
    redemption.valid?
    assert_includes redemption.errors[:base], "User must have sufficient balance for redemption"
  end

  test "should be valid when user has sufficient balance" do
    rich_user = users(:high_points_user)
    redemption = RewardRedemption.new(@valid_params.merge(user: rich_user))
    redemption.valid?
    assert redemption.valid?
  end

  test "should show correct error message when redeemed_at is missing" do
    redemption = RewardRedemption.new(@valid_params)
    redemption.redeemed_at = nil
    redemption.define_singleton_method(:set_redeemed_at) { }
    redemption.valid?
    assert_includes redemption.errors[:redeemed_at], "can't be blank"
  end

  test "should set redeemed_at after validation" do
    redemption = RewardRedemption.new(@valid_params)
    redemption.valid?
    assert_not_nil redemption.redeemed_at
  end

  test "should set redeemed_at as Time object" do
    redemption = RewardRedemption.new(@valid_params)
    redemption.valid?
    assert_kind_of Time, redemption.redeemed_at
  end

  test "should not override existing redeemed_at when present" do
    specific_time = 1.week.ago
    redemption = RewardRedemption.new(@valid_params.merge(redeemed_at: specific_time))
    redemption.valid?
    assert_equal specific_time.to_i, redemption.redeemed_at.to_i
  end

  # Association tests
  test "should return correct user from association" do
    assert_equal @user, @valid_redemption.user
  end

  test "should respond to user association" do
    assert_respond_to @valid_redemption, :user
  end

  test "should return correct reward from association" do
    assert_equal @reward, @valid_redemption.reward
  end

  test "should respond to reward association" do
    assert_respond_to @valid_redemption, :reward
  end

  # Scope tests
  test "should order redemptions by redeemed_at descending in recent scope" do
    recent_redemptions = RewardRedemption.recent
    redeemed_times = recent_redemptions.pluck(:redeemed_at)
    assert_equal redeemed_times.sort.reverse, redeemed_times
  end

  test "should return redemptions for specific user in for_user scope" do
    user_redemptions = RewardRedemption.for_user(@user)
    assert_includes user_redemptions, @valid_redemption
  end

  test "should only include redemptions for specified user in for_user scope" do
    user_redemptions = RewardRedemption.for_user(@user)
    user_redemptions.each do |redemption|
      assert_equal @user, redemption.user
    end
  end

  test "should exclude other users redemptions from for_user scope" do
    other_user = users(:another_user)
    user_redemptions = RewardRedemption.for_user(@user)
    user_redemptions.each do |redemption|
      assert_not_equal other_user, redemption.user
    end
  end

  test "should include current month redemptions in this_month scope" do
    this_month_redemption = RewardRedemption.create!(@valid_params.merge(redeemed_at: Time.current))
    this_month_redemptions = RewardRedemption.this_month
    assert_includes this_month_redemptions, this_month_redemption
  end

  test "should exclude last month redemptions from this_month scope" do
    last_month_redemption = RewardRedemption.create!(@valid_params.merge(redeemed_at: 1.month.ago))
    this_month_redemptions = RewardRedemption.this_month
    assert_not_includes this_month_redemptions, last_month_redemption
  end

  test "should order redemptions by points_spent ascending in by_points_spent scope" do
    redemptions = RewardRedemption.by_points_spent
    points_spent = redemptions.pluck(:points_spent)
    assert_equal points_spent.sort, points_spent
  end
end
