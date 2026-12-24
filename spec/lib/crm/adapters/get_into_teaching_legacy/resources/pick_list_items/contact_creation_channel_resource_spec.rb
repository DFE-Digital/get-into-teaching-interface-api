require "rails_helper"

RSpec.describe CRM::Adapters::GetIntoTeachingLegacy::Resources::PickListItems::ContactCreationChannelResource do
  let(:client) { instance_double(CRM::Adapters::GetIntoTeachingLegacy::Client) }

  subject(:resource) { described_class.new(client) }

  describe "#sources" do
    it "returns a GIT PickListItems::ContactCreationChannel::SourcesResource" do
      expect(resource.sources).to be_a(CRM::Adapters::GetIntoTeachingLegacy::Resources::PickListItems::ContactCreationChannel::SourcesResource)
    end
  end

  describe "#services" do
    it "returns a GIT PickListItems::ContactCreationChannel::ServicesResource" do
      expect(resource.services).to be_a(CRM::Adapters::GetIntoTeachingLegacy::Resources::PickListItems::ContactCreationChannel::ServicesResource)
    end
  end

  describe "#activities" do
    it "returns a GIT PickListItems::ContactCreationChannel::ActivitiesResource" do
      expect(resource.activities).to be_a(CRM::Adapters::GetIntoTeachingLegacy::Resources::PickListItems::ContactCreationChannel::ActivitiesResource)
    end
  end
end
