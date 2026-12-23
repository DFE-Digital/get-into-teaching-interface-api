require "rails_helper"

RSpec.describe "CRM access token", type: :request do
  include APIHelper

  let(:token_url) { "https://login.microsoftonline.com/#{ENV.fetch('AZURE_TENANT_ID')}/oauth2/v2.0/token" }

  before do
    countries = double(all: [])
    allow(CRM::Client).to receive(:new).and_return(double(lookup_items: double(countries:)))
  end

  context "when the new integration is active" do
    before { Feature.create!(name: "new_integration", active: true) }

    it "passes the Entra ID token to the CRM adapter" do
      allow(CRM::Adapters::GetIntoTeaching::Client).to receive(:new).and_call_original

      get(api_lookup_items_countries_path, headers:)

      expect(CRM::Adapters::GetIntoTeaching::Client)
        .to have_received(:new).with(api_token: CRMTokenHelper::CRM_TOKEN)
    end

    it "returns 503 when the token cannot be fetched" do
      stub_request(:post, token_url).to_return(status: 500, body: "")

      get(api_lookup_items_countries_path, headers:)

      expect(response).to have_http_status(:service_unavailable)
      expect(response.parsed_body["errors"].first["error"]).to eq("ServiceUnavailable")
    end

    it "does not request a CRM token when the API token is invalid" do
      get(api_lookup_items_countries_path, headers: { "Authorization" => "Bearer invalid" })

      expect(response).to have_http_status(:unauthorized)
      expect(a_request(:post, token_url)).not_to have_been_made
    end
  end

  context "when the new integration is inactive" do
    it "uses the legacy adapter with the consumer's CRM key and does not request a token" do
      allow(CRM::Adapters::GetIntoTeachingLegacy::Client).to receive(:new).and_call_original

      get(api_lookup_items_countries_path, headers:)

      expect(CRM::Adapters::GetIntoTeachingLegacy::Client)
        .to have_received(:new).with(api_key: anything)
      expect(a_request(:post, token_url)).not_to have_been_made
    end
  end
end
