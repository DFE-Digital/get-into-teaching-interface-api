require "rails_helper"

RSpec.describe CRM::Resources::PickListItems::PhoneCallResource do
  subject(:resource) { described_class.new }

  describe "#channels" do
    it "raises CRM::UnsupportedResourceError" do
      expect { resource.channels }.to raise_error(CRM::UnsupportedResourceError)
    end
  end
end
