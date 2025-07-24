require "test_helper"

class UserTest < ActiveSupport::TestCase
  def setup
    @valid_user = users(:valid_user)
    @user_params = {
      first_name: "Test",
      last_name: "User",
      email_address: "test@example.com",
      password: "password123",
      points_balance: 100
    }
  end

  test "should be valid with valid attributes" do
    user = User.new(@user_params)
    assert user.valid?
  end

  test "should be invalid when first_name is missing" do
    user = User.new(@user_params.except(:first_name))
    assert_not user.valid?
  end

  test "should show correct error message when first_name is missing" do
    user = User.new(@user_params.except(:first_name))
    user.valid?
    assert_includes user.errors[:first_name], "can't be blank"
  end

  test "should be invalid when first_name is empty string" do
    user = User.new(@user_params.merge(first_name: ""))
    assert_not user.valid?
  end

  test "should show correct error message when first_name is empty" do
    user = User.new(@user_params.merge(first_name: ""))
    user.valid?
    assert_includes user.errors[:first_name], "can't be blank"
  end

  test "should be invalid when first_name exceeds maximum length" do
    user = User.new(@user_params.merge(first_name: "a" * 51))
    assert_not user.valid?
  end

  test "should show correct error message when first_name is too long" do
    user = User.new(@user_params.merge(first_name: "a" * 51))
    user.valid?
    assert_includes user.errors[:first_name], "is too long (maximum is 50 characters)"
  end

  test "should be valid when first_name is at maximum length" do
    user = User.new(@user_params.merge(first_name: "a" * 50))
    assert user.valid?
  end

  test "should be invalid when last_name is missing" do
    user = User.new(@user_params.except(:last_name))
    assert_not user.valid?
  end

  test "should show correct error message when last_name is missing" do
    user = User.new(@user_params.except(:last_name))
    user.valid?
    assert_includes user.errors[:last_name], "can't be blank"
  end

  test "should be invalid when last_name exceeds maximum length" do
    user = User.new(@user_params.merge(last_name: "a" * 51))
    assert_not user.valid?
  end

  test "should show correct error message when last_name is too long" do
    user = User.new(@user_params.merge(last_name: "a" * 51))
    user.valid?
    assert_includes user.errors[:last_name], "is too long (maximum is 50 characters)"
  end

  test "should be valid when last_name is at maximum length" do
    user = User.new(@user_params.merge(last_name: "a" * 50))
    assert user.valid?
  end

  test "should be invalid when email_address is missing" do
    user = User.new(@user_params.except(:email_address))
    assert_not user.valid?
  end

  test "should show correct error message when email_address is missing" do
    user = User.new(@user_params.except(:email_address))
    user.valid?
    assert_includes user.errors[:email_address], "can't be blank"
  end

  test "should be invalid with plain string" do
    user = User.new(@user_params.merge(email_address: "invalid"))
    assert_not user.valid?
  end

  test "should be invalid with email missing username" do
    user = User.new(@user_params.merge(email_address: "@example.com"))
    assert_not user.valid?
  end

  test "should be invalid with email missing domain" do
    user = User.new(@user_params.merge(email_address: "user@"))
    assert_not user.valid?
  end

  test "should be invalid with email missing at symbol" do
    user = User.new(@user_params.merge(email_address: "user.example.com"))
    assert_not user.valid?
  end

  test "should be invalid with email missing top level domain" do
    user = User.new(@user_params.merge(email_address: "user@example"))
    assert_not user.valid?
  end

  test "should be invalid with email containing spaces" do
    user = User.new(@user_params.merge(email_address: "user name@example.com"))
    assert_not user.valid?
  end

  test "should show correct error message for invalid email format" do
    user = User.new(@user_params.merge(email_address: "invalid"))
    user.valid?
    assert_includes user.errors[:email_address], "must be a valid email address"
  end

  test "should be valid with standard email format" do
    user = User.new(@user_params.merge(email_address: "user@example.com"))
    assert user.valid?
  end

  test "should be valid with email containing dots" do
    user = User.new(@user_params.merge(email_address: "test.user@example.com"))
    assert user.valid?
  end

  test "should be valid with email containing plus sign" do
    user = User.new(@user_params.merge(email_address: "user+tag@example.com"))
    assert user.valid?
  end

  test "should be valid with email containing numbers" do
    user = User.new(@user_params.merge(email_address: "user123@example-site.com"))
    assert user.valid?
  end

  test "should be valid with email containing subdomain" do
    user = User.new(@user_params.merge(email_address: "user@sub.example.com"))
    assert user.valid?
  end

  test "should be invalid with duplicate email address" do
    User.create!(@user_params)
    duplicate_user = User.new(@user_params)
    assert_not duplicate_user.valid?
  end

  test "should be invalid with duplicate email address in different case" do
    User.create!(@user_params)
    duplicate_user = User.new(@user_params.merge(email_address: @user_params[:email_address].upcase))
    assert_not duplicate_user.valid?
  end

  test "should show correct error message for duplicate email" do
    User.create!(@user_params)
    duplicate_user = User.new(@user_params)
    duplicate_user.valid?
    assert_includes duplicate_user.errors[:email_address], "has already been taken"
  end

  test "should be invalid when points_balance is missing" do
    user = User.new(@user_params.except(:points_balance))
    user.points_balance = nil
    assert_not user.valid?
  end

  test "should show correct error message when points_balance is missing" do
    user = User.new(@user_params.except(:points_balance))
    user.points_balance = nil
    user.valid?
    assert_includes user.errors[:points_balance], "can't be blank"
  end

  test "should be invalid with negative points_balance" do
    user = User.new(@user_params.merge(points_balance: -1))
    assert_not user.valid?
  end

  test "should show correct error message for negative points_balance" do
    user = User.new(@user_params.merge(points_balance: -1))
    user.valid?
    assert_includes user.errors[:points_balance], "must be greater than or equal to 0"
  end

  test "should be valid with zero points_balance" do
    user = User.new(@user_params.merge(points_balance: 0))
    assert user.valid?
  end

  test "should be invalid when password is missing on creation" do
    user = User.new(@user_params.except(:password))
    assert_not user.valid?
  end

  test "should show correct error message when password is missing" do
    user = User.new(@user_params.except(:password))
    user.valid?
    assert_includes user.errors[:password], "can't be blank"
  end

  test "should be invalid when password is too short" do
    user = User.new(@user_params.merge(password: "short"))
    assert_not user.valid?
  end

  test "should show correct error message when password is too short" do
    user = User.new(@user_params.merge(password: "short"))
    user.valid?
    assert_includes user.errors[:password], "is too short (minimum is 8 characters)"
  end

  test "should be invalid when password is too long" do
    user = User.new(@user_params.merge(password: "a" * 73))
    assert_not user.valid?
  end

  test "should show correct error message when password is too long" do
    user = User.new(@user_params.merge(password: "a" * 73))
    user.valid?
    assert_includes user.errors[:password], "is too long (maximum is 72 characters)"
  end

  test "should be valid when password is at minimum length" do
    user = User.new(@user_params.merge(password: "a" * 8))
    assert user.valid?
  end

  test "should be valid when password is at maximum length" do
    user = User.new(@user_params.merge(password: "a" * 72))
    assert user.valid?
  end

  # Email normalization on save
  test "should normalize email_address to lowercase on save" do
    user = User.new(@user_params.merge(email_address: "JOHN.SMITH@NEWSITE.COM"))
    user.save!
    assert_equal "john.smith@newsite.com", user.email_address
  end

  test "should normalize email_address on update" do
    @valid_user.email_address = "JANE.DOE@NEWSITE.COM"
    @valid_user.save!
    @valid_user.reload
    assert_equal "jane.doe@newsite.com", @valid_user.email_address
  end

  # Association tests
  test "should respond to reward_redemptions association" do
    assert_respond_to @valid_user, :reward_redemptions
  end

  test "should destroy associated reward_redemptions when user is destroyed" do
    user = User.create!(@user_params)
    reward = rewards(:valid_reward)
    user.reward_redemptions.create!(reward: reward, points_spent: reward.points_cost)

    assert_difference "RewardRedemption.count", -1 do
      user.destroy!
    end
  end

  # Authentication
  test "should authenticate user with valid email and password" do
    result = User.authenticate("john.doe@example.com", "password123")
    assert_equal @valid_user, result
  end

  test "should authenticate with case insensitive email" do
    result = User.authenticate("JOHN.DOE@EXAMPLE.COM", "password123")
    assert_equal @valid_user, result
  end

  test "should authenticate with email containing whitespace" do
    result = User.authenticate("  john.doe@example.com  ", "password123")
    assert_equal @valid_user, result
  end

  test "should return nil when authenticating with invalid email" do
    result = User.authenticate("nonexistent@example.com", "password123")
    assert_nil result
  end

  test "should return falsy when authenticating with invalid password" do
    result = User.authenticate("john.doe@example.com", "wrongpassword")
    assert_not result
  end

  # Token generation
  test "should generate a token" do
    token = @valid_user.generate_token
    assert_not_nil token
  end

  test "should generate token as string" do
    token = @valid_user.generate_token
    assert_kind_of String, token
  end

  test "should include user_id in generated token" do
    token = @valid_user.generate_token
    decoded = JWT.decode(token, Rails.application.secret_key_base).first
    assert_equal @valid_user.id, decoded["user_id"]
  end

  test "should include future expiration time in generated token" do
    token = @valid_user.generate_token
    decoded = JWT.decode(token, Rails.application.secret_key_base).first
    assert decoded["exp"] > Time.current.to_i
  end

  test "should set token expiration to 24 hours from now" do
    token = @valid_user.generate_token
    decoded = JWT.decode(token, Rails.application.secret_key_base).first
    expected_exp = 24.hours.from_now.to_i
    assert_in_delta expected_exp, decoded["exp"], 60
  end

  # Point balance checking
  test "should return true when user has sufficient points" do
    assert @valid_user.sufficient_balance?(500)
  end

  test "should return true when user has exact points needed" do
    assert @valid_user.sufficient_balance?(1000)
  end

  test "should return false when user has insufficient points" do
    assert_not @valid_user.sufficient_balance?(1001)
  end

  test "should return false when user needs much more points than available" do
    assert_not @valid_user.sufficient_balance?(2000)
  end

  test "should return true when zero points are needed" do
    assert @valid_user.sufficient_balance?(0)
  end

  # Point deduction
  test "should reduce points_balance when deducting points" do
    initial_balance = @valid_user.points_balance
    @valid_user.deduct_points!(100)
    assert_equal initial_balance - 100, @valid_user.points_balance
  end

  test "should raise error when deducting more points than available" do
    assert_raises(InsufficientPointsError) do
      @valid_user.deduct_points!(2000)
    end
  end

  test "should not change balance when deduction fails" do
    initial_balance = @valid_user.points_balance
    assert_raises(InsufficientPointsError) do
      @valid_user.deduct_points!(2000)
    end
    @valid_user.reload
    assert_equal initial_balance, @valid_user.points_balance
  end

  test "should allow deducting exact balance amount" do
    user = users(:zero_points_user)
    user.update!(points_balance: 100)
    user.deduct_points!(100)
    assert_equal 0, user.points_balance
  end

  # Point addition
  test "should increase points_balance when adding points" do
    initial_balance = @valid_user.points_balance
    @valid_user.add_points!(500)
    assert_equal initial_balance + 500, @valid_user.points_balance
  end

  test "should handle adding zero points" do
    initial_balance = @valid_user.points_balance
    @valid_user.add_points!(0)
    assert_equal initial_balance, @valid_user.points_balance
  end

  test "should handle adding large amounts of points" do
    initial_balance = @valid_user.points_balance
    @valid_user.add_points!(1_000_000)
    assert_equal initial_balance + 1_000_000, @valid_user.points_balance
  end

  # Concurrency and locking
  test "should successfully deduct points when balance is sufficient" do
    user = User.create!(@user_params.merge(points_balance: 1000))
    user.deduct_points!(500)
    assert_equal 500, user.points_balance
  end

  test "should fail subsequent deduction when insufficient points remain" do
    user = User.create!(@user_params.merge(points_balance: 1000))
    user.deduct_points!(500)
    assert_raises(InsufficientPointsError) do
      user.deduct_points!(600)
    end
  end

  test "should reload user data before deducting points" do
    user = User.create!(@user_params.merge(points_balance: 1000))
    User.where(id: user.id).update_all(points_balance: 500)
    assert_raises(InsufficientPointsError) do
      user.deduct_points!(600)
    end
  end

  test "should validate points_balance when user has zero points" do
    user = users(:zero_points_user)
    assert_raises(InsufficientPointsError) do
      user.deduct_points!(1)
    end
  end
end
