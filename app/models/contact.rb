class Contact < ApplicationRecord
    validates :name, presence: true
    validates :cell, presence: true
    validates :name, uniqueness: true
    validates :cell, uniqueness: true
end
