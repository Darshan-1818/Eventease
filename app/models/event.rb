class Event < ApplicationRecord

    has_one_attached :main_image
    has_many :bookings
end
