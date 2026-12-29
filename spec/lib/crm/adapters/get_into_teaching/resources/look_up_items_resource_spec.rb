require "rails_helper"

RSpec.describe CRM::Adapters::GetIntoTeaching::Resources::LookUpItemsResource do
  let(:client) { instance_double(CRM::Adapters::GetIntoTeaching::Client) }

  subject(:resource) { described_class.new(client) }

  describe "#countries" do
    it "raises CRM::UnsupportedResourceError" do
      expect { resource.countries }.to raise_error(CRM::UnsupportedResourceError)
    end
  end

  describe "#degree_countries" do
    it "returns a GIT LookUpItems::DegreeCountriesResource" do
      expect(resource.degree_countries).to be_a(CRM::Adapters::GetIntoTeaching::Resources::LookUpItems::DegreeCountriesResource)
    end
  end

  describe "#teaching_subjects" do
    it "returns a GIT LookUpItems::TeachingSubjectsResource" do
      expect(resource.teaching_subjects).to be_a(CRM::Adapters::GetIntoTeaching::Resources::LookUpItems::TeachingSubjectsResource)
    end
  end
end
