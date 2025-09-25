class Post < ApplicationRecord
  validates :title, presence: true, length: { in: 6..20 }
  validates :url, presence: true
  validate :url_start_with_http

  belongs_to :user
  has_many :comments

  def url_start_with_http
    if url.present? && !url.start_with?("http")
      errors.add(:url, "must begin with http")
    end
  end
end
