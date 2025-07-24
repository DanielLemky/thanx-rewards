require "test_helper"

class Api::V1::AuthControllerTest < ActionDispatch::IntegrationTest
  setup do
    @user = users(:valid_user)
    @valid_auth_params = {
      auth: {
        email: @user.email_address,
        password: "password123"
      }
    }
    @invalid_auth_params = {
      auth: {
        email: @user.email_address,
        password: "wrongpassword"
      }
    }
  end

  test "should login with valid credentials" do
    post "/api/v1/auth/login", params: @valid_auth_params, as: :json
    assert_response :ok
    json_response = JSON.parse(response.body)
    assert json_response["token"].present?
    assert_equal @user.id, json_response["user"]["id"]
    assert_equal @user.first_name, json_response["user"]["first_name"]
    assert_equal @user.last_name, json_response["user"]["last_name"]
    assert_equal @user.email_address, json_response["user"]["email_address"]
    assert_equal @user.points_balance, json_response["user"]["points_balance"]
  end

  test "should not login with invalid password" do
    post "/api/v1/auth/login", params: @invalid_auth_params, as: :json
    assert_response :unauthorized
    json_response = JSON.parse(response.body)
    assert_equal "Invalid email or password", json_response["error"]
  end

  test "should not login with non-existent email" do
    invalid_params = {
      auth: {
        email: "nonexistent@example.com",
        password: "password123"
      }
    }
    post "/api/v1/auth/login", params: invalid_params, as: :json
    assert_response :unauthorized
    json_response = JSON.parse(response.body)
    assert_equal "Invalid email or password", json_response["error"]
  end

  test "should handle missing auth parameters" do
    post "/api/v1/auth/login", params: {}, as: :json
    assert_response :bad_request
  end

  test "should handle missing email parameter" do
    params = {
      auth: {
        password: "password123"
      }
    }
    assert_raises(NoMethodError) do
      post "/api/v1/auth/login", params: params, as: :json
    end
  end

  test "should handle missing password parameter" do
    params = {
      auth: {
        email: @user.email_address
      }
    }
    post "/api/v1/auth/login", params: params, as: :json
    assert_response :unauthorized
    json_response = JSON.parse(response.body)
    assert_equal "Invalid email or password", json_response["error"]
  end
end
