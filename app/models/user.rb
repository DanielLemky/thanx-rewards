class User < ApplicationRecord
  include ValidationConstants

  has_secure_password
  has_many :reward_redemptions, dependent: :destroy

  validates :first_name,
    presence: true,
    length: { minimum: MIN_NAME_LENGTH, maximum: MAX_NAME_LENGTH }

  validates :last_name,
    presence: true,
    length: { minimum: MIN_NAME_LENGTH, maximum: MAX_NAME_LENGTH }

  validates :email_address,
    presence: true,
    uniqueness: { case_sensitive: false },
    format: { with: EMAIL_REGEX, message: "must be a valid email address" }

  validates :points_balance,
    presence: true,
    numericality: {
      greater_than_or_equal_to: MIN_POINTS_BALANCE,
      only_integer: true
    }

  validates :password,
    length: { minimum: MIN_PASSWORD_LENGTH, maximum: MAX_PASSWORD_LENGTH },
    allow_nil: true

  before_save :normalize_email

  def self.authenticate(email, password)
    user = find_by(email_address: email.downcase.strip)
    user&.authenticate(password)
  end

  def generate_token
    JWT.encode({ user_id: id, exp: 24.hours.from_now.to_i }, Rails.application.secret_key_base)
  end

  def sufficient_balance?(points_needed)
    points_balance >= points_needed
  end

  def deduct_points!(amount)
    with_lock do
      reload
      raise InsufficientPointsError, "Not enough points" unless sufficient_balance?(amount)

      update!(points_balance: points_balance - amount)
    end
  end

  def add_points!(amount)
    with_lock do
      update!(points_balance: points_balance + amount)
    end
  end

  private

  def normalize_email
    self.email_address = email_address.downcase.strip
  end
end
