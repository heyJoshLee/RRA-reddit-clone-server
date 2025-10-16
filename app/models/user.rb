class User < ApplicationRecord
  validates :username, length: { minimum: 3, maximum: 50 }, uniqueness: { case_sensitive: false }
  validates :email, presence: true, uniqueness: true, length: { minimum: 3 }, uniqueness: { case_sensitive: false }

  has_many :posts
end