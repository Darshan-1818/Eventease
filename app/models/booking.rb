class Booking < ApplicationRecord
  belongs_to :event

    validates :name, presence: true
    validates :age, presence: true, numericality: { only_integer: true, greater_than_or_equal_to: 18, less_than_or_equal_to: 100, message: "must be a valid age between 18 and 100" }
end
