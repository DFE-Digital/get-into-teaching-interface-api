require "rails_helper"

RSpec.describe CRM::Adapters::GetIntoTeachingLegacy::Resources::PickListItems::PhoneCallResource do
  let(:client) { instance_double(CRM::Adapters::GetIntoTeachingLegacy::Client) }

  subject(:resource) { described_class.new(client) }

  describe "#channels" do
    it "returns a GIT PickListItems::PhoneCall::ChannelsResource" do
      expect(resource.channels).to be_a(CRM::Adapters::GetIntoTeachingLegacy::Resources::PickListItems::PhoneCall::ChannelsResource)
    end
  end
end
