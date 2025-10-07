class Book < ApplicationRecord
  belongs_to :library

  validates :title, presence: true
  validates :description, presence: true
  validates :library_id, presence: true

end
