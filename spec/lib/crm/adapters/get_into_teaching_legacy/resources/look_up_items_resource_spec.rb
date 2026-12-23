require "rails_helper"

RSpec.describe CRM::Adapters::GetIntoTeachingLegacy::Resources::LookUpItemsResource do
  let(:client) { instance_double(CRM::Adapters::GetIntoTeachingLegacy::Client) }

  subject(:resource) { described_class.new(client) }

  describe "#countries" do
    it "returns a GIT LookUpItems::CountriesResource" do
      expect(resource.countries).to be_a(CRM::Adapters::GetIntoTeachingLegacy::Resources::LookUpItems::CountriesResource)
    end
  end

  describe "#degree_countries" do
    it "returns a GIT LookUpItems::DegreeCountriesResource" do
      expect(resource.degree_countries).to be_a(CRM::Adapters::GetIntoTeachingLegacy::Resources::LookUpItems::DegreeCountriesResource)
    end
  end

  describe "#teaching_subjects" do
    it "returns a GIT LookUpItems::TeachingSubjectsResource" do
      expect(resource.teaching_subjects).to be_a(CRM::Adapters::GetIntoTeachingLegacy::Resources::LookUpItems::TeachingSubjectsResource)
    end
  end
end
