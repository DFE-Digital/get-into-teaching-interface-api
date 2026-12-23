class API::ApplicationController < ActionController::API
  include ActionController::HttpAuthentication::Token::ControllerMethods
  include TokenAuth
  include Cacheable
  include ErrorHandling

  before_action :require_crm_token!, if: :new_integration_active?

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

  def require_crm_token!
    @crm_token ||= CRM::AccessToken.fetch
  end

  def crm_client
    @client ||= CRM::Client.new(adapter: crm_adapter)
  end

  def crm_adapter
    if new_integration_active?
      CRM::Adapters::GetIntoTeaching::Client.new(api_token: @crm_token)
    else
      CRM::Adapters::GetIntoTeachingLegacy::Client.new(api_key: @current_api_token.crm_key)
    end
  end

  def new_integration_active?
    return @new_integration_active if defined?(@new_integration_active)

    @new_integration_active = Feature.new_integration_active?
  end
end
