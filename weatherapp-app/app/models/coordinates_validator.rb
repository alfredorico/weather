# frozen_string_literal: true 

class CoordinatesValidator
  include ActiveModel::Model
  include ActiveModel::Attributes

  attribute :latitude, :string
  attribute :longitude, :string

  validates :latitude,
            presence: true,
            numericality: {
              greater_than_or_equal_to: -90,
              less_than_or_equal_to: 90,
              allow_blank: true
            }

  validates :longitude,
            presence: true,
            numericality: {
              greater_than_or_equal_to: -180,
              less_than_or_equal_to: 180,
              allow_blank: true
            }
end