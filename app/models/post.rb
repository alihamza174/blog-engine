class Post < ApplicationRecord
    extend FriendlyId
    friendly_id :title, use: :slugged
    has_many :comments, dependent: :destroy
    validates :title, presence: true
    validates :content, presence: true
    has_rich_text :content
    scope :recent, -> { order(created_at: :desc) }
end
