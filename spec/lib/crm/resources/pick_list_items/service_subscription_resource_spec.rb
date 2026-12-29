require "rails_helper"

RSpec.describe CRM::Resources::PickListItems::ServiceSubscriptionResource do
  subject(:resource) { described_class.new }

  describe "#types" do
    it "raises CRM::UnsupportedResourceError" do
      expect { resource.types }.to raise_error(CRM::UnsupportedResourceError)
    end
  end
end
