class Book < ApplicationRecord
  enum :format, { ebook: 0, audiobook: 1 }, default: :ebook
  enum :status, { draft: 0, published: 1 }, default: :draft

  validates :title, :slug, presence: true
  validates :slug, uniqueness: true
  validates :isbn, uniqueness: true, allow_nil: true
end
