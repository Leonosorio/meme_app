class Post < ApplicationRecord
  belongs_to :user

  has_one_attached :imagen

  has_many :likes, dependent: :destroy
  has_many :comments, dependent: :destroy

  validates :titulo, presence: true, length: { minimum: 3 }
  validates :descripcion, presence: true
  validates :imagen, presence: true
end