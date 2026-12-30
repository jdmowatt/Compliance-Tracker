class Deadline < ApplicationRecord
  belongs_to :business

  validates :title, :due_on, presence: true

  scope :overdue, -> { where(completed: false).where(due_on: ...Date.current) }
  scope :upcoming, -> { where(completed: false).where(due_on: Date.current..(Date.current + 30)) }
end
