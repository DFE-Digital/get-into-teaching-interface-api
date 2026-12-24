require "rails_helper"

RSpec.describe CRM::AccessToken do
  subject(:access_token) do
    described_class.new(
      cache:,
      tenant_id: "tenant-123",
      client_id: "client-abc",
      client_secret: "secret-xyz",
      scope: "api://crm/.default"
    )
  end

  let(:cache) { ActiveSupport::Cache::MemoryStore.new }
  let(:token_url) { "https://login.microsoftonline.com/tenant-123/oauth2/v2.0/token" }

  def stub_token_response(status: 200, body: { access_token: "token-1", expires_in: 3600 })
    stub_request(:post, token_url).to_return(
      status:,
      headers: { "Content-Type" => "application/json" },
      body: body.to_json,
    )
  end

  describe "#fetch" do
    it "requests a client credentials token from Entra ID" do
      stub_token_response

      access_token.fetch

      expect(
        a_request(:post, token_url).with(body: {
          grant_type: "client_credentials",
          client_id: "client-abc",
          client_secret: "secret-xyz",
          scope: "api://crm/.default",
        })
      ).to have_been_made.once
    end

    it "returns the access token" do
      stub_token_response

      expect(access_token.fetch).to eq("token-1")
    end

    it "reuses the cached token without calling Entra ID again" do
      stub_token_response

      access_token.fetch
      expect(access_token.fetch).to eq("token-1")

      expect(a_request(:post, token_url)).to have_been_made.once
    end

    it "shares one token across instances" do
      stub_token_response

      access_token.fetch
      described_class.new(
        cache:, tenant_id: "tenant-123", client_id: "client-abc", client_secret: "secret-xyz", scope: "api://crm/.default"
      ).fetch

      expect(a_request(:post, token_url)).to have_been_made.once
    end

    it "requests a new token once the cached one is about to expire" do
      stub_request(:post, token_url).to_return(
        { status: 200, headers: { "Content-Type" => "application/json" }, body: { access_token: "token-1", expires_in: 3600 }.to_json },
        { status: 200, headers: { "Content-Type" => "application/json" }, body: { access_token: "token-2", expires_in: 3600 }.to_json },
      )

      expect(access_token.fetch).to eq("token-1")

      travel_to(Time.current + 3600.seconds - 30.seconds) do
        expect(access_token.fetch).to eq("token-2")
      end
    end

    it "keeps using the cached token before the renewal point" do
      stub_token_response

      access_token.fetch

      travel_to(Time.current + 3600.seconds - 120.seconds) do
        expect(access_token.fetch).to eq("token-1")
      end
      expect(a_request(:post, token_url)).to have_been_made.once
    end

    it "raises an error when Entra ID rejects the request" do
      stub_token_response(status: 401, body: { error: "invalid_client" })

      expect { access_token.fetch }.to raise_error(described_class::Error, /status 401/)
    end

    it "raises an error when the response has no access token" do
      stub_token_response(body: { expires_in: 3600 })

      expect { access_token.fetch }.to raise_error(described_class::Error, /did not include an access token/)
    end

    it "raises an error when the request times out" do
      stub_request(:post, token_url).to_timeout

      expect { access_token.fetch }.to raise_error(described_class::Error, /Faraday::ConnectionFailed|Faraday::TimeoutError/)
    end

    it "does not cache a failed response" do
      stub_token_response(status: 500, body: {})

      expect { access_token.fetch }.to raise_error(described_class::Error)
      expect(cache.read(described_class::CACHE_KEY)).to be_nil
    end
  end
end
