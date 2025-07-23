class Api::V1::UsersController < Api::V1::BaseController
  def show
    render_success({
      id: current_user.id,
      first_name: current_user.first_name,
      last_name: current_user.last_name,
      email_address: current_user.email_address,
      points_balance: current_user.points_balance
    })
  end
end
