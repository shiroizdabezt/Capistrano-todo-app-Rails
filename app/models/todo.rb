class Todo < ApplicationRecord
  belongs_to :user

  validates :title, presence: true

  # Sắp xếp các todo chưa hoàn thành lên trước
  scope :ordered, -> { order(completed: :asc, created_at: :desc) }
end