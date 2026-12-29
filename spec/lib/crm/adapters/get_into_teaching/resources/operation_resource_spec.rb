require "rails_helper"

RSpec.describe CRM::Adapters::GetIntoTeaching::Resources::OperationResource do
  let(:base_url) { "https://test.example.com" }
  let(:client) { CRM::Adapters::GetIntoTeaching::Client.new(base_url:, api_token: "test-key") }

  subject(:resource) { described_class.new(client) }

  describe "#health_check" do
    it "returns an empty hash when the CRM API is healthy" do
      stub_request(:get, "#{base_url}/api/operations/crm_health_check").to_return(status: 200)

      expect(resource.health_check).to eq({})
    end

    it "raises an error when the CRM API is unhealthy" do
      stub_request(:get, "#{base_url}/api/operations/crm_health_check")
        .to_return(status: 500, body: { error: "down" }.to_json, headers: { "Content-Type" => "application/json" })

      expect { resource.health_check }.to raise_error(CRM::Adapters::GetIntoTeaching::Resource::Error)
    end
  end
end
