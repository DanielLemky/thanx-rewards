module ValidationConstants
  # Email validation regex
  EMAIL_REGEX = /\A[\w+\-.]+@[a-z\d\-]+(\.[a-z\d\-]+)*\.[a-z]+\z/i

  # Name validation constants
  MIN_NAME_LENGTH = 1
  MAX_NAME_LENGTH = 50

  # Points validation constants
  MIN_POINTS_BALANCE = 0
  MIN_POINTS_COST = 1

  # Password validation constants
  MIN_PASSWORD_LENGTH = 8
  MAX_PASSWORD_LENGTH = 128

  # Description validation constants
  MAX_DESCRIPTION_LENGTH = 500
end
