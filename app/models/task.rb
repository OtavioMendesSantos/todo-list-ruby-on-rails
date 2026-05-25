class Task < ApplicationRecord
  belongs_to :user

  validates :title, presence: true

  def as_json(options = {})
    super(options.merge(only: [:id, :title, :description, :completed]))
  end
end
