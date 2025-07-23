class User < ApplicationRecord
  has_secure_password
  has_many :reward_redemptions, dependent: :destroy

  validates :email_address, presence: true, uniqueness: { case_sensitive: false }
  validates :first_name, :last_name, presence: true
  before_save :normalize_email

  def self.authenticate(email, password)
    user = find_by(email_address: email.downcase.strip)
    user&.authenticate(password)
  end

  def generate_token
    JWT.encode({ user_id: id, exp: 24.hours.from_now.to_i }, Rails.application.secret_key_base)
  end

  private

  def normalize_email
    self.email_address = email_address.downcase.strip
  end
end
