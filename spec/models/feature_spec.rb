require "rails_helper"

RSpec.describe Feature do
  describe ".new_integration_active?" do
    it "returns false when the feature does not exist" do
      expect(described_class.new_integration_active?).to be(false)
    end

    it "returns false when the feature is inactive" do
      create(:feature)

      expect(described_class.new_integration_active?).to be(false)
    end

    it "returns true when the feature is active" do
      create(:feature, :active)

      expect(described_class.new_integration_active?).to be(true)
    end
  end

  describe ".new_integration_inactive?" do
    it "returns true when the feature does not exist" do
      expect(described_class.new_integration_inactive?).to be(true)
    end

    it "returns true when the feature is inactive" do
      create(:feature)

      expect(described_class.new_integration_inactive?).to be(true)
    end

    it "returns false when the feature is active" do
      create(:feature, :active)

      expect(described_class.new_integration_inactive?).to be(false)
    end
  end
end
