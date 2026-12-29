require "rails_helper"

RSpec.describe CRM::Resources::LookUpItemsResource do
  subject(:resource) { described_class.new }

  describe "#countries" do
    it "raises CRM::UnsupportedResourceError" do
      expect { resource.countries }.to raise_error(CRM::UnsupportedResourceError)
    end
  end

  describe "#degree_countries" do
    it "raises CRM::UnsupportedResourceError" do
      expect { resource.degree_countries }.to raise_error(CRM::UnsupportedResourceError)
    end
  end

  describe "#teaching_subjects" do
    it "raises CRM::UnsupportedResourceError" do
      expect { resource.teaching_subjects }.to raise_error(CRM::UnsupportedResourceError)
    end
  end
end
