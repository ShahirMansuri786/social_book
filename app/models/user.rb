class User < ApplicationRecord
  devise :database_authenticatable, :registerable,
         :recoverable, :rememberable, :validatable

  # validates :name, presence: true
  validates :email, presence: true, uniqueness: true
  has_one_attached :avatar

  validates :name,
            presence: true,
            length: { minimum: 3, maximum: 50 }

  validates :bio,
            length: { maximum: 250 },
            allow_blank: true
  has_many :posts, dependent: :destroy
  has_many :comments, dependent: :destroy
  has_many :likes, dependent: :destroy
end
