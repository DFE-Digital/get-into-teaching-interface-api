require "rails_helper"

RSpec.describe CRM::Resources::PickListItems::QualificationResource do
  subject(:resource) { described_class.new }

  describe "#degree_statuses" do
    it "raises CRM::UnsupportedResourceError" do
      expect { resource.degree_statuses }.to raise_error(CRM::UnsupportedResourceError)
    end
  end

  describe "#types" do
    it "raises CRM::UnsupportedResourceError" do
      expect { resource.types }.to raise_error(CRM::UnsupportedResourceError)
    end
  end

  describe "#uk_degree_grades" do
    it "raises CRM::UnsupportedResourceError" do
      expect { resource.uk_degree_grades }.to raise_error(CRM::UnsupportedResourceError)
    end
  end
end
