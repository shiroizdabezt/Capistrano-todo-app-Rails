class User < ApplicationRecord
  # Thêm tính năng xác thực an toàn
  has_secure_password

  # Quan hệ
  has_many :todos, dependent: :destroy # Xóa user thì xóa luôn todo

  # Xác thực
  validates :email, presence: true, uniqueness: true, format: { with: URI::MailTo::EMAIL_REGEXP }
  validates :password, length: { minimum: 6 }, if: -> { new_record? || !password.nil? }
end