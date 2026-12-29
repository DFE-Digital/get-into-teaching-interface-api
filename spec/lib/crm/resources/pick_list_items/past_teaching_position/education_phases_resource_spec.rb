require "rails_helper"

RSpec.describe CRM::Resources::PickListItems::PastTeachingPosition::EducationPhasesResource do
  subject(:resource) { described_class.new }

  describe "#all" do
    it "raises CRM::UnsupportedResourceError" do
      expect { resource.all }.to raise_error(CRM::UnsupportedResourceError)
    end
  end
end
