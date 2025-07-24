require "test_helper"

class RewardTest < ActiveSupport::TestCase
  def setup
    @valid_reward = rewards(:valid_reward)
    @expensive_reward = rewards(:expensive_reward)
    @unavailable_reward = rewards(:unavailable_reward)
    @valid_params = {
      name: "Test Reward",
      description: "Test Description",
      points_cost: 100,
      available: true
    }
  end

  test "should be valid with valid attributes" do
    assert @valid_reward.valid?
  end

  test "should be invalid when name is missing" do
    reward = Reward.new(@valid_params.except(:name))
    assert_not reward.valid?
  end

  test "should show correct error message when name is missing" do
    reward = Reward.new(@valid_params.except(:name))
    reward.valid?
    assert_includes reward.errors[:name], "can't be blank"
  end

  test "should be invalid when name is empty string" do
    reward = Reward.new(@valid_params.merge(name: ""))
    assert_not reward.valid?
  end

  test "should show correct error message when name is too short" do
    reward = Reward.new(@valid_params.merge(name: ""))
    reward.valid?
    assert_includes reward.errors[:name], "is too short (minimum is 1 character)"
  end

  test "should be invalid when name exceeds maximum length" do
    long_name = "a" * 51
    reward = Reward.new(@valid_params.merge(name: long_name))
    assert_not reward.valid?
  end

  test "should show correct error message when name is too long" do
    long_name = "a" * 51
    reward = Reward.new(@valid_params.merge(name: long_name))
    reward.valid?
    assert_includes reward.errors[:name], "is too long (maximum is 50 characters)"
  end

  test "should be valid when name is at minimum length" do
    reward = Reward.new(@valid_params.merge(name: "A"))
    assert reward.valid?
  end

  test "should be valid when name is at maximum length" do
    max_name = "a" * 50
    reward = Reward.new(@valid_params.merge(name: max_name))
    assert reward.valid?
  end

  test "should be invalid when description is missing" do
    reward = Reward.new(@valid_params.except(:description))
    assert_not reward.valid?
  end

  test "should show correct error message when description is missing" do
    reward = Reward.new(@valid_params.except(:description))
    reward.valid?
    assert_includes reward.errors[:description], "can't be blank"
  end

  test "should be invalid when description exceeds maximum length" do
    long_description = "a" * 501
    reward = Reward.new(@valid_params.merge(description: long_description))
    assert_not reward.valid?
  end

  test "should show correct error message when description is too long" do
    long_description = "a" * 501
    reward = Reward.new(@valid_params.merge(description: long_description))
    reward.valid?
    assert_includes reward.errors[:description], "is too long (maximum is 500 characters)"
  end

  test "should be valid when description is at maximum length" do
    max_description = "a" * 500
    reward = Reward.new(@valid_params.merge(description: max_description))
    assert reward.valid?
  end

  # Points validation
  test "should be invalid when points_cost is missing" do
    reward = Reward.new(@valid_params.except(:points_cost))
    assert_not reward.valid?
  end

  test "should show correct error message when points_cost is missing" do
    reward = Reward.new(@valid_params.except(:points_cost))
    reward.valid?
    assert_includes reward.errors[:points_cost], "can't be blank"
  end

  test "should be invalid when points_cost is zero" do
    reward = Reward.new(@valid_params.merge(points_cost: 0))
    assert_not reward.valid?
  end

  test "should show correct error message when points_cost is zero" do
    reward = Reward.new(@valid_params.merge(points_cost: 0))
    reward.valid?
    assert_includes reward.errors[:points_cost], "must be greater than or equal to 1"
  end

  test "should be invalid when points_cost is negative" do
    reward = Reward.new(@valid_params.merge(points_cost: -1))
    assert_not reward.valid?
  end

  test "should show correct error message when points_cost is negative" do
    reward = Reward.new(@valid_params.merge(points_cost: -1))
    reward.valid?
    assert_includes reward.errors[:points_cost], "must be greater than or equal to 1"
  end

  test "should be invalid when points_cost is not integer" do
    reward = Reward.new(@valid_params.merge(points_cost: 10.5))
    assert_not reward.valid?
  end

  test "should show correct error message when points_cost is not integer" do
    reward = Reward.new(@valid_params.merge(points_cost: 10.5))
    reward.valid?
    assert_includes reward.errors[:points_cost], "must be an integer"
  end

  test "should be invalid when points_cost is not numeric" do
    reward = Reward.new(@valid_params.merge(points_cost: "invalid"))
    assert_not reward.valid?
  end

  test "should show correct error message when points_cost is not numeric" do
    reward = Reward.new(@valid_params.merge(points_cost: "invalid"))
    reward.valid?
    assert_includes reward.errors[:points_cost], "is not a number"
  end

  test "should be valid when points_cost is at minimum value" do
    reward = Reward.new(@valid_params.merge(points_cost: 1))
    assert reward.valid?
  end

  # Available validation
  test "should be invalid when available is nil" do
    reward = Reward.new(@valid_params.merge(available: nil))
    assert_not reward.valid?
  end

  test "should show correct error message when available is nil" do
    reward = Reward.new(@valid_params.merge(available: nil))
    reward.valid?
    assert_includes reward.errors[:available], "is not included in the list"
  end

  test "should be valid when available is true" do
    reward = Reward.new(@valid_params.merge(available: true))
    assert reward.valid?
  end

  test "should be valid when available is false" do
    reward = Reward.new(@valid_params.merge(available: false))
    assert reward.valid?
  end

  # Association tests
  test "should respond to reward_redemptions association" do
    assert_respond_to @valid_reward, :reward_redemptions
  end

  test "should restrict deletion when has redemptions" do
    user = users(:valid_user)
    @valid_reward.reward_redemptions.create!(user: user, points_spent: @valid_reward.points_cost)
    assert_raises(ActiveRecord::DeleteRestrictionError) do
      @valid_reward.destroy!
    end
  end

  # Available scope tests
  test "should include available rewards in available scope" do
    available_rewards = Reward.available
    assert_includes available_rewards, @valid_reward
  end

  test "should include expensive rewards in available scope when available" do
    available_rewards = Reward.available
    assert_includes available_rewards, @expensive_reward
  end

  test "should exclude unavailable rewards from available scope" do
    available_rewards = Reward.available
    assert_not_includes available_rewards, @unavailable_reward
  end

  # Unavailable scope tests
  test "should include unavailable rewards in unavailable scope" do
    unavailable_rewards = Reward.unavailable
    assert_includes unavailable_rewards, @unavailable_reward
  end

  test "should exclude available rewards from unavailable scope" do
    unavailable_rewards = Reward.unavailable
    assert_not_includes unavailable_rewards, @valid_reward
  end

  test "should exclude expensive available rewards from unavailable scope" do
    unavailable_rewards = Reward.unavailable
    assert_not_includes unavailable_rewards, @expensive_reward
  end

  # By cost scope tests
  test "should order rewards by points_cost in by_cost scope" do
    rewards = Reward.by_cost
    costs = rewards.pluck(:points_cost)
    assert_equal costs.sort, costs
  end
end
