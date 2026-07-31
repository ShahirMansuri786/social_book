class Post < ApplicationRecord
  belongs_to :user
  has_one_attached :image
  validates :caption, presence: true
  validates :image, presence: true
  has_many :comments, dependent: :destroy
  has_many :likes, dependent: :destroy

end
