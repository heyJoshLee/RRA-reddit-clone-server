class Post < ApplicationRecord
  validates :title, length: { minimum: 5, maximum: 200 }
  validates :content, length: { maximum: 1000}
  belongs_to :user

end