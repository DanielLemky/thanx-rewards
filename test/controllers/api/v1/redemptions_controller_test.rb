require "test_helper"

class Api::V1::RedemptionsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:valid_user)
    @reward = rewards(:valid_reward)
    @expensive_reward = rewards(:expensive_reward)
    @token = @user.generate_token
    @headers = { "Authorization" => "Bearer #{@token}" }
  end

  test "should get index with valid token" do
    get "/api/v1/redemptions", headers: @headers
    assert_response :ok
    json_response = JSON.parse(response.body)
    assert json_response.is_a?(Array)
  end

  test "should not get index without token" do
    get "/api/v1/redemptions"
    assert_response :unauthorized
    json_response = JSON.parse(response.body)
    assert_equal "Unauthorized", json_response["error"]
  end

  test "should not get index with invalid token" do
    invalid_headers = { "Authorization" => "Bearer invalid_token" }
    get "/api/v1/redemptions", headers: invalid_headers

    assert_response :unauthorized
    json_response = JSON.parse(response.body)
    assert_equal "Unauthorized", json_response["error"]
  end

  test "should not create redemption without token" do
    redemption_params = {
      redemption: {
        reward_id: @reward.id
      }
    }
    assert_no_difference("RewardRedemption.count") do
      post "/api/v1/redemptions", params: redemption_params, as: :json
    end
    assert_response :unauthorized
  end
end
