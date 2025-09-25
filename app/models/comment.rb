class Comment < ApplicationRecord
  validates :title, presence: true, length: { in: 4..20 }
  validates :body, presence: true

  belongs_to :post
  belongs_to :user
end
