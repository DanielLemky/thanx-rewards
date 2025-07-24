require "test_helper"

class Api::V1::RewardsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:valid_user)
    @token = @user.generate_token
    @headers = { "Authorization" => "Bearer #{@token}" }
  end

  test "should get index with valid token" do
    get "/api/v1/rewards", headers: @headers
    assert_response :ok
    json_response = JSON.parse(response.body)
    assert json_response.is_a?(Array)

    json_response.each do |reward|
      assert reward["available"]
      assert reward["id"].present?
      assert reward["name"].present?
      assert reward["description"].present?
      assert reward["points_cost"].present?
      assert reward.key?("sufficient_balance")
    end
  end

  test "should not get index without token" do
    get "/api/v1/rewards"

    assert_response :unauthorized
    json_response = JSON.parse(response.body)
    assert_equal "Unauthorized", json_response["error"]
  end

  test "should not get index with invalid token" do
    invalid_headers = { "Authorization" => "Bearer invalid_token" }
    get "/api/v1/rewards", headers: invalid_headers

    assert_response :unauthorized
    json_response = JSON.parse(response.body)
    assert_equal "Unauthorized", json_response["error"]
  end
end
