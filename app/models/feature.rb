class Feature < ApplicationRecord
  audited only: :active

  def self.new_integration_active?
    find_by(name: "new_integration")&.active? || false
  end

  def self.new_integration_inactive?
    !new_integration_active?
  end
end
