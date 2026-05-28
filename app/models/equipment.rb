class Equipment < ApplicationRecord
  belongs_to :category
  has_many :maintenance_records, dependent: :destroy

  validates :name, presence: true, length: { minimum: 3 }
  validates :serial_number, presence: true, uniqueness: true, format: { with: /\A[A-Z]{3}-\d{3}\z/, message: "must be format XXX-NNN (e.g., LAP-001)" }
  validates :status, presence: true, inclusion: { in: ["available", "in_use", "maintenance"] }

  before_validation :upcase_serial_number

  private

  def upcase_serial_number
    self.serial_number = serial_number.upcase if serial_number.present?
  end
end
