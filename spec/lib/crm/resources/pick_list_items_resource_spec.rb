require "rails_helper"

RSpec.describe CRM::Resources::PickListItemsResource do
  subject(:resource) { described_class.new }

  describe "#candidate" do
    it "raises CRM::UnsupportedResourceError" do
      expect { resource.candidate }.to raise_error(CRM::UnsupportedResourceError)
    end
  end

  describe "#qualification" do
    it "raises CRM::UnsupportedResourceError" do
      expect { resource.qualification }.to raise_error(CRM::UnsupportedResourceError)
    end
  end

  describe "#past_teaching_position" do
    it "raises CRM::UnsupportedResourceError" do
      expect { resource.past_teaching_position }.to raise_error(CRM::UnsupportedResourceError)
    end
  end

  describe "#teaching_event" do
    it "raises CRM::UnsupportedResourceError" do
      expect { resource.teaching_event }.to raise_error(CRM::UnsupportedResourceError)
    end
  end

  describe "#phone_call" do
    it "raises CRM::UnsupportedResourceError" do
      expect { resource.phone_call }.to raise_error(CRM::UnsupportedResourceError)
    end
  end

  describe "#service_subscription" do
    it "raises CRM::UnsupportedResourceError" do
      expect { resource.service_subscription }.to raise_error(CRM::UnsupportedResourceError)
    end
  end

  describe "#contact_creation_channel" do
    it "raises CRM::UnsupportedResourceError" do
      expect { resource.contact_creation_channel }.to raise_error(CRM::UnsupportedResourceError)
    end
  end
end
