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

  describe "#crm_diagnostics" do
    let(:url) { "#{base_url}/api/operations/crm_diagnostics" }

    it "returns a CRMDiagnosticsResource when connected" do
      stub_request(:get, url).to_return(
        status: 200,
        body: {
          configured: true,
          url: "https://example.crm.dynamics.com",
          clientId: "client-1",
          clientSecretLength: 40,
          usingConnectionString: false,
          isReady: true,
          lastError: "",
          lastException: nil,
          connectedOrgUniqueName: "org-unique",
          connectedOrgFriendlyName: "Org",
          connectedOrgVersion: "9.2.0.0",
          connectedOrgUri: "https://example.crm.dynamics.com/",
          whoAmI: { userId: "user-1", businessUnitId: "bu-1", organizationId: "org-1" },
        }.to_json,
        headers: { "Content-Type" => "application/json" },
      )

      result = resource.crm_diagnostics

      expect(result).to be_a(CRM::Resources::Operations::CRMDiagnosticsResource)
      expect(result.configured).to be(true)
      expect(result.client_secret_length).to eq(40)
      expect(result.is_ready).to be(true)
      expect(result.connected_org_version).to eq("9.2.0.0")
      expect(result.who_am_i).to eq(user_id: "user-1", business_unit_id: "bu-1", organization_id: "org-1")
    end

    it "returns a CRMDiagnosticsResource in stub mode" do
      stub_request(:get, url).to_return(
        status: 200,
        body: { configured: false, url: nil, clientId: nil, clientSecretLength: 0, usingConnectionString: false, mode: "stub" }.to_json,
        headers: { "Content-Type" => "application/json" },
      )

      expect(resource.crm_diagnostics.to_h).to eq(
        configured: false,
        url: nil,
        client_id: nil,
        client_secret_length: 0,
        using_connection_string: false,
        mode: "stub",
      )
    end

    it "returns the connection error details" do
      stub_request(:get, url).to_return(
        status: 200,
        body: {
          configured: true, url: "https://example.crm.dynamics.com", clientId: "client-1", clientSecretLength: 40,
          usingConnectionString: false, error: "InvalidOperationException", message: "Login failed", inner: nil
        }.to_json,
        headers: { "Content-Type" => "application/json" },
      )

      result = resource.crm_diagnostics

      expect(result.error).to eq("InvalidOperationException")
      expect(result.message).to eq("Login failed")
      expect(result.inner).to be_nil
    end

    it "raises NotFoundError when diagnostics are unavailable upstream" do
      stub_request(:get, url).to_return(status: 404)

      expect { resource.crm_diagnostics }.to raise_error(CRM::Adapters::GetIntoTeaching::Resource::NotFoundError)
    end
  end
end
