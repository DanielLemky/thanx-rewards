class Api::V1::AuthController < ApplicationController
  def login
    user = User.authenticate(auth_params[:email], auth_params[:password])

    if user
      token = user.generate_token
      render_success({
        token: token,
        user: {
          id: user.id,
          first_name: user.first_name,
          last_name: user.last_name,
          email_address: user.email_address,
          points_balance: user.points_balance
        }
      })
    else
      render_error("Invalid email or password", :unauthorized)
    end
  end

  private

  def auth_params
    params.require(:auth).permit(:email, :password)
  end

  def render_error(message, status = :unprocessable_entity)
    render json: { error: message }, status: status
  end

  def render_success(data, status = :ok)
    render json: data, status: status
  end
end
