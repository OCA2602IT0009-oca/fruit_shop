class Product < ApplicationRecord
    has_many :cart_items
    validates :name, presence: true, uniqueness: true
    validates :price, presence: true

    has_many :orders, dependent: :destroy

    # Active Storage（商品画像）
    has_one_attached :photo
    
    has_many :cart_items
    has_many :order_details
    has_many :orders, through: :order_details

    # 商品画像のサムネイルを生成
    def thumbnail
      photo.variant(resize_to_limit: [150, 150]).processed  # 画像を 150x150 ピクセル以内にリサイズ
    end
    
    # Enum（販売状況）
    enum :status, { on_sale: 0, sold_out: 1 }
end
