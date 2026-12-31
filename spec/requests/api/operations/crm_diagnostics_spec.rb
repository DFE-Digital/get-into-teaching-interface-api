require "rails_helper"

RSpec.describe "GET /api/operations/crm_diagnostics", type: :request do
  include APIHelper

  let(:operation_resource) { double }
  let(:diagnostics) do
    CRM::Resources::Operations::CRMDiagnosticsResource.new(
      configured: true,
      url: "https://example.crm.dynamics.com",
      client_id: "client-1",
      client_secret_length: 40,
      using_connection_string: false,
      is_ready: true,
      who_am_i: { user_id: "user-1", business_unit_id: "bu-1", organization_id: "org-1" },
    )
  end

  before do
    allow(operation_resource).to receive(:crm_diagnostics).and_return(diagnostics)
    allow(CRM::Client).to receive(:new).and_return(instance_double(CRM::Client, operations: operation_resource))
  end

  it "returns 200 with the diagnostics" do
    get(api_operations_crm_diagnostics_path, headers:)

    expect(response).to have_http_status(:ok)
    expect(response.parsed_body).to include(
      "configured" => true,
      "client_secret_length" => 40,
      "who_am_i" => { "user_id" => "user-1", "business_unit_id" => "bu-1", "organization_id" => "org-1" },
    )
  end

  context "when the upstream API returns a 404" do
    before do
      allow(operation_resource).to receive(:crm_diagnostics)
        .and_raise(CRM::Adapters::GetIntoTeaching::Resource::NotFoundError)
    end

    it "returns 404" do
      get(api_operations_crm_diagnostics_path, headers:)

      expect(response).to have_http_status(:not_found)
    end
  end

  context "when the upstream API fails" do
    before do
      allow(operation_resource).to receive(:crm_diagnostics)
        .and_raise(CRM::Adapters::GetIntoTeaching::Resource::Error)
    end

    it "returns 503 Service Unavailable" do
      get(api_operations_crm_diagnostics_path, headers:)

      expect(response).to have_http_status(:service_unavailable)
    end
  end

  context "without an API token" do
    it "returns 401 Unauthorized" do
      get(api_operations_crm_diagnostics_path)

      expect(response).to have_http_status(:unauthorized)
    end
  end

  context "when the legacy adapter is active" do
    before { allow(CRM::Client).to receive(:new).and_call_original }

    it "returns 501 Not Implemented" do
      get(api_operations_crm_diagnostics_path, headers:)

      expect(response).to have_http_status(:not_implemented)
      expect(response.parsed_body["errors"]).to contain_exactly(
        "error" => "NotImplemented",
        "message" => "CRM::Adapters::GetIntoTeachingLegacy::Resources::OperationResource does not support #crm_diagnostics",
      )
    end
  end

  context "when the current adapter is active" do
    let(:base_url) { ENV.fetch("GET_INTO_TEACHING_BASE_URL") }

    before do
      create(:feature, :active)
      allow(CRM::AccessToken).to receive(:fetch).and_return("crm-token")
      allow(CRM::Client).to receive(:new).and_call_original
      stub_request(:get, "#{base_url}/api/operations/crm_diagnostics").to_return(
        status: 200,
        body: { configured: false, url: nil, clientId: nil, clientSecretLength: 0, usingConnectionString: false, mode: "stub" }.to_json,
        headers: { "Content-Type" => "application/json" },
      )
    end

    it "calls the upstream diagnostics endpoint and returns the result" do
      get(api_operations_crm_diagnostics_path, headers:)

      expect(response).to have_http_status(:ok)
      expect(response.parsed_body).to eq(
        "configured" => false,
        "url" => nil,
        "client_id" => nil,
        "client_secret_length" => 0,
        "using_connection_string" => false,
        "mode" => "stub",
      )
    end
  end
end
