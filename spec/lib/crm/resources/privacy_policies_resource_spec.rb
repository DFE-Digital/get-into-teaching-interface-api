require "rails_helper"

RSpec.describe CRM::Resources::PrivacyPoliciesResource do
  subject(:resource) { described_class.new }

  describe "#find" do
    it "raises CRM::UnsupportedResourceError" do
      expect { resource.find }.to raise_error(CRM::UnsupportedResourceError)
    end
  end
end
