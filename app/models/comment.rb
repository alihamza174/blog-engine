class Comment < ApplicationRecord
    belongs_to :post
    has_rich_text :content
    validates :content, presence: true, length: { minimum: 10, maximum: 500 }
end
