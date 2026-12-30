class Business < ApplicationRecord
  ENTITY_TYPES = %w[LLC Corporation Nonprofit].freeze

  validates :name, presence: true
  validates :entity_type, inclusion: { in: ENTITY_TYPES, message: "must be one of: #{ENTITY_TYPES.join(', ')}" }
  has_many :deadlines, dependent: :destroy
  belongs_to :user
end
