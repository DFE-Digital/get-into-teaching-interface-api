require "rails_helper"

RSpec.describe CRM::Resources::PickListItems::ContactCreationChannelResource do
  subject(:resource) { described_class.new }

  describe "#sources" do
    it "raises CRM::UnsupportedResourceError" do
      expect { resource.sources }.to raise_error(CRM::UnsupportedResourceError)
    end
  end

  describe "#services" do
    it "raises CRM::UnsupportedResourceError" do
      expect { resource.services }.to raise_error(CRM::UnsupportedResourceError)
    end
  end

  describe "#activities" do
    it "raises CRM::UnsupportedResourceError" do
      expect { resource.activities }.to raise_error(CRM::UnsupportedResourceError)
    end
  end
end
