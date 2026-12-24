module CRM
  # Fetches and caches the Entra ID client-credentials token used to call the CRM API.
  # The token belongs to this application, so a single cache entry is shared by all consumers.
  class AccessToken
    class Error < StandardError; end

    CACHE_KEY = "crm/access_token".freeze
    EXPIRY_BUFFER = 60
    AUTHORITY_URL = "https://login.microsoftonline.com".freeze

    def self.fetch(...)
      new(...).fetch
    end

    def initialize(
      cache: Rails.cache,
      tenant_id: ENV.fetch("AZURE_TENANT_ID"),
      client_id: ENV.fetch("CLIENT_ID"),
      client_secret: ENV.fetch("CLIENT_SECRET"),
      scope: ENV.fetch("CRM_SCOPE")
    )
      @cache = cache
      @tenant_id = tenant_id
      @client_id = client_id
      @client_secret = client_secret
      @scope = scope
    end

    def fetch
      cache.read(CACHE_KEY) || refresh
    end

  private

    attr_reader :cache, :tenant_id, :client_id, :client_secret, :scope

    def refresh
      body = request_token
      token = body["access_token"]
      expires_in = body["expires_in"].to_i

      raise Error, "CRM token response did not include an access token" if token.blank? || expires_in <= 0

      cache.write(CACHE_KEY, token, expires_in: [ expires_in - EXPIRY_BUFFER, 1 ].max)
      token
    end

    def request_token
      response = connection.post("/#{tenant_id}/oauth2/v2.0/token", {
        grant_type: "client_credentials",
        client_id:,
        client_secret:,
        scope:,
      })

      raise Error, "CRM token request failed with status #{response.status}" unless response.success?

      response.body
    rescue Faraday::Error => e
      raise Error, "CRM token request failed: #{e.class}"
    end

    def connection
      Faraday.new(url: AUTHORITY_URL, request: { open_timeout: 5, timeout: 10 }) do |f|
        f.request :url_encoded
        f.response :json
      end
    end
  end
end
