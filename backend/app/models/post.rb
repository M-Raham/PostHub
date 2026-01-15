class Post < ApplicationRecord
  belongs_to :author, class_name: 'User'

  validates :title, presence: true, length: { minimum: 1, maximum: 255 }
  validates :content, presence: true
end
