require "vcr"
require "webmock/rspec"

module CRMTokenHelper
  CRM_TOKEN = "test-crm-access-token".freeze

  def stub_crm_token_request
    stub_request(:post, "https://login.microsoftonline.com/#{ENV.fetch('AZURE_TENANT_ID')}/oauth2/v2.0/token")
      .to_return(
        status: 200,
        headers: { "Content-Type" => "application/json" },
        body: { access_token: CRM_TOKEN, expires_in: 3600, token_type: "Bearer" }.to_json,
      )
  end
end

VCR.configure do |config|
  config.ignore_hosts "login.microsoftonline.com"
end

RSpec.configure do |config|
  config.include CRMTokenHelper, type: :request
  config.before(type: :request) { stub_crm_token_request }
end
