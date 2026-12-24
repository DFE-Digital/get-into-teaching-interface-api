class API::ApplicationController < ActionController::API
  class NotAuthorisedError < StandardError; end
  include ActionController::HttpAuthentication::Token::ControllerMethods
  include TokenAuth
  include Cacheable
  include ErrorHandling

  before_action :require_crm_token!

  def require_crm_token!
    @crm_token ||= Rails.cache.fetch(
      key: @current_api_token.hashed_token,
      expires_in: fetch_crm_token.fetch("expires_in") - 60
    ) do
      fetch_crm_token.fetch("access_token")
    end
  end

  def fetch_crm_token
    @crm_token_body ||= conn.post("/#{ENV.fetch('AZURE_TENANT_ID')}/oauth2/v2.0/token") do |req|
      req.body = {
        grant_type: "client_credentials",
        client_id: ENV.fetch("CLIENT_ID"),
        client_secret: ENV.fetch("CLIENT_SECRET"),
        scope: ENV.fetch("CRM_SCOPE"),
      }
    end.body
  end

  def conn
    Faraday.new(url: "https://login.microsoftonline.com") do |f|
      f.request :url_encoded
      f.response :json
    end
  end

  def render_errors(messages, status)
    render status:, json: {
      errors: messages.map { |message| { error: status.to_s.camelize, message: } },
    }
  end

  def render_error_objects(errors, status)
    render status:, json: {
      errors: errors.map do |error|
        {
          error: status.to_s.camelize,
          message: error.message,
          attribute: error.attribute,
        }
      end,
    }
  end

  private

  def crm_client
    @client ||= CRM::Client.new(
      adapter: CRM::Adapters::GetIntoTeaching::Client.new(
        api_token: @crm_token,
      )
    )
  end
end
