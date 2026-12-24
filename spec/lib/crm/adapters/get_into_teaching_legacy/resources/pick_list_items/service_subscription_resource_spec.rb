require "rails_helper"

RSpec.describe CRM::Adapters::GetIntoTeachingLegacy::Resources::PickListItems::ServiceSubscriptionResource do
  let(:client) { instance_double(CRM::Adapters::GetIntoTeachingLegacy::Client) }

  subject(:resource) { described_class.new(client) }

  describe "#types" do
    it "returns a GIT PickListItems::ServiceSubscription::TypesResource" do
      expect(resource.types).to be_a(CRM::Adapters::GetIntoTeachingLegacy::Resources::PickListItems::ServiceSubscription::TypesResource)
    end
  end
end
