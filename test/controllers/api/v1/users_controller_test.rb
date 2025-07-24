require "test_helper"

class Api::V1::UsersControllerTest < ActionDispatch::IntegrationTest
  def setup
    @user = users(:valid_user)
    @another_user = users(:another_user)
    @valid_token = @user.generate_token
    @expired_token = generate_expired_token(@user)
    @invalid_token = "invalid.token.here"
    @headers = { "Authorization" => "Bearer #{@valid_token}" }
  end

  test "should return unauthorized when no authorization header provided" do
    get api_v1_user_url
    assert_response :unauthorized
  end

  test "should return correct error message when no authorization header provided" do
    get api_v1_user_url
    assert_equal "Unauthorized", JSON.parse(response.body)["error"]
  end

  test "should return unauthorized when authorization header is empty" do
    get api_v1_user_url, headers: { "Authorization" => "" }
    assert_response :unauthorized
  end

  test "should return unauthorized when authorization header missing Bearer prefix" do
    get api_v1_user_url, headers: { "Authorization" => @valid_token }
    assert_response :unauthorized
  end

  test "should return unauthorized when token is invalid" do
    get api_v1_user_url, headers: { "Authorization" => "Bearer #{@invalid_token}" }
    assert_response :unauthorized
  end

  test "should return correct error message when token is invalid" do
    get api_v1_user_url, headers: { "Authorization" => "Bearer #{@invalid_token}" }
    assert_equal "Unauthorized", JSON.parse(response.body)["error"]
  end

  test "should return unauthorized when token is expired" do
    get api_v1_user_url, headers: { "Authorization" => "Bearer #{@expired_token}" }
    assert_response :unauthorized
  end

  test "should return correct error message when token is expired" do
    get api_v1_user_url, headers: { "Authorization" => "Bearer #{@expired_token}" }
    assert_equal "Unauthorized", JSON.parse(response.body)["error"]
  end

  test "should return unauthorized when token references non-existent user" do
    non_existent_user_token = generate_token_for_non_existent_user
    get api_v1_user_url, headers: { "Authorization" => "Bearer #{non_existent_user_token}" }
    assert_response :unauthorized
  end

  test "should return success when valid token provided" do
    get api_v1_user_url, headers: @headers
    assert_response :success
  end

  test "should authenticate user with valid token" do
    get api_v1_user_url, headers: @headers
    assert_response :ok
  end

  test "should return JSON response" do
    get api_v1_user_url, headers: @headers
    assert_equal "application/json; charset=utf-8", response.content_type
  end

  test "should include user id in response" do
    get api_v1_user_url, headers: @headers
    json_response = JSON.parse(response.body)
    assert_equal @user.id, json_response["id"]
  end

  test "should include user first_name in response" do
    get api_v1_user_url, headers: @headers
    json_response = JSON.parse(response.body)
    assert_equal @user.first_name, json_response["first_name"]
  end

  test "should include user last_name in response" do
    get api_v1_user_url, headers: @headers
    json_response = JSON.parse(response.body)
    assert_equal @user.last_name, json_response["last_name"]
  end

  test "should include user email_address in response" do
    get api_v1_user_url, headers: @headers
    json_response = JSON.parse(response.body)
    assert_equal @user.email_address, json_response["email_address"]
  end

  test "should include user points_balance in response" do
    get api_v1_user_url, headers: @headers
    json_response = JSON.parse(response.body)
    assert_equal @user.points_balance, json_response["points_balance"]
  end

  test "should return current user data only" do
    get api_v1_user_url, headers: @headers
    json_response = JSON.parse(response.body)
    assert_not_equal @another_user.id, json_response["id"]
  end

  test "should return current points balance" do
    original_balance = @user.points_balance
    @user.update!(points_balance: original_balance + 500)
    get api_v1_user_url, headers: @headers
    json_response = JSON.parse(response.body)
    assert_equal original_balance + 500, json_response["points_balance"]
  end

  test "should not include password_digest in response" do
    get api_v1_user_url, headers: @headers
    json_response = JSON.parse(response.body)
    assert_not_includes json_response.keys, "password_digest"
  end

  test "should not include created_at in response" do
    get api_v1_user_url, headers: @headers
    json_response = JSON.parse(response.body)
    assert_not_includes json_response.keys, "created_at"
  end

  test "should not include updated_at in response" do
    get api_v1_user_url, headers: @headers
    json_response = JSON.parse(response.body)
    assert_not_includes json_response.keys, "updated_at"
  end

  test "should accept GET requests" do
    get api_v1_user_url, headers: @headers
    assert_response :ok
  end

  private

  def generate_expired_token(user)
    payload = {
      user_id: user.id,
      exp: 1.hour.ago.to_i
    }
    JWT.encode(payload, Rails.application.secret_key_base)
  end

  def generate_token_for_non_existent_user
    payload = {
      user_id: 99999,
      exp: 24.hours.from_now.to_i
    }
    JWT.encode(payload, Rails.application.secret_key_base)
  end
end
