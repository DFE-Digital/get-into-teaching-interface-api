require "rails_helper"

RSpec.describe CRM::Resources::PickListItems::TeachingEventResource do
  subject(:resource) { described_class.new }

  describe "#types" do
    it "raises CRM::UnsupportedResourceError" do
      expect { resource.types }.to raise_error(CRM::UnsupportedResourceError)
    end
  end

  describe "#regions" do
    it "raises CRM::UnsupportedResourceError" do
      expect { resource.regions }.to raise_error(CRM::UnsupportedResourceError)
    end
  end

  describe "#statuses" do
    it "raises CRM::UnsupportedResourceError" do
      expect { resource.statuses }.to raise_error(CRM::UnsupportedResourceError)
    end
  end

  describe "#registration_channels" do
    it "raises CRM::UnsupportedResourceError" do
      expect { resource.registration_channels }.to raise_error(CRM::UnsupportedResourceError)
    end
  end

  describe "#accessibility_items" do
    it "raises CRM::UnsupportedResourceError" do
      expect { resource.accessibility_items }.to raise_error(CRM::UnsupportedResourceError)
    end
  end
end
