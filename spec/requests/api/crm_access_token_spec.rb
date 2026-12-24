require "rails_helper"

RSpec.describe "CRM access token", type: :request do
  include APIHelper

  let(:token_url) { "https://login.microsoftonline.com/#{ENV.fetch('AZURE_TENANT_ID')}/oauth2/v2.0/token" }

  before do
    countries = double(all: [])
    allow(CRM::Client).to receive(:new).and_return(double(lookup_items: double(countries:)))
  end

  context "when the new integration is active" do
    before { create(:feature, :active) }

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

  shared_examples "uses the legacy adapter" do
    it "uses the legacy adapter with the consumer's CRM key and does not request a token" do
      allow(CRM::Adapters::GetIntoTeachingLegacy::Client).to receive(:new).and_call_original

      get(api_lookup_items_countries_path, headers:)

      expect(CRM::Adapters::GetIntoTeachingLegacy::Client)
        .to have_received(:new).with(api_key: ENV.fetch("ADMIN_CRM_KEY"))
      expect(a_request(:post, token_url)).not_to have_been_made
    end
  end

  context "when the new integration feature does not exist" do
    include_examples "uses the legacy adapter"
  end

  context "when the new integration is inactive" do
    before { create(:feature) }

    include_examples "uses the legacy adapter"
  end

  context "when the feature flag is switched between requests" do
    let!(:feature) { create(:feature) }

    before do
      allow(CRM::Adapters::GetIntoTeachingLegacy::Client).to receive(:new).and_call_original
      allow(CRM::Adapters::GetIntoTeaching::Client).to receive(:new).and_call_original
    end

    it "moves from the legacy adapter to the new adapter" do
      get(api_lookup_items_countries_path, headers:)

      expect(CRM::Adapters::GetIntoTeachingLegacy::Client).to have_received(:new).once
      expect(CRM::Adapters::GetIntoTeaching::Client).not_to have_received(:new)
      expect(a_request(:post, token_url)).not_to have_been_made

      feature.update!(active: true)
      get(api_lookup_items_countries_path, headers:)

      expect(CRM::Adapters::GetIntoTeachingLegacy::Client).to have_received(:new).once
      expect(CRM::Adapters::GetIntoTeaching::Client)
        .to have_received(:new).once.with(api_token: CRMTokenHelper::CRM_TOKEN)
      expect(a_request(:post, token_url)).to have_been_made.once
    end

    it "moves from the new adapter back to the legacy adapter" do
      feature.update!(active: true)
      get(api_lookup_items_countries_path, headers:)

      expect(CRM::Adapters::GetIntoTeaching::Client).to have_received(:new).once

      feature.update!(active: false)
      get(api_lookup_items_countries_path, headers:)

      expect(CRM::Adapters::GetIntoTeaching::Client).to have_received(:new).once
      expect(CRM::Adapters::GetIntoTeachingLegacy::Client)
        .to have_received(:new).once.with(api_key: ENV.fetch("ADMIN_CRM_KEY"))
    end
  end

  context "when caching is enabled and the feature flag is switched" do
    let!(:feature) { create(:feature) }
    let(:cache) { ActiveSupport::Cache::MemoryStore.new }
    let(:path) { api_lookup_items_countries_path(force_cache_miss: false) }

    before do
      allow(Rails).to receive(:cache).and_return(cache)

      allow(CRM::Client).to receive(:new) do |adapter:|
        value = adapter.is_a?(CRM::Adapters::GetIntoTeaching::Client) ? "new" : "legacy"
        double(lookup_items: double(countries: double(all: [ { "value" => value } ])))
      end
    end

    it "does not serve a response cached by the other adapter" do
      get(path, headers:)
      expect(response.parsed_body).to eq([ { "value" => "legacy" } ])

      feature.update!(active: true)
      get(path, headers:)
      expect(response.parsed_body).to eq([ { "value" => "new" } ])

      feature.update!(active: false)
      get(path, headers:)
      expect(response.parsed_body).to eq([ { "value" => "legacy" } ])

      expect(CRM::Client).to have_received(:new).twice
    end
  end
end
