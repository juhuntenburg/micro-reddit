class User < ApplicationRecord
  validates :name, presence: true, length: { in: 6..20 }, uniqueness: true
  validates :password, presence: true, length: { in: 8..16 }

  has_many :posts
  has_many :comments
end
