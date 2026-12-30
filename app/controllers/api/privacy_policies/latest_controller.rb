class API::PrivacyPolicies::LatestController < API::ApplicationController
  def show
    data = Rails.cache.fetch(endpoint_cache_key, **cache_options.to_h) do
      crm_client.privacy_policies.find("latest")
    end
    render json: data
  end

  private

  def not_found_resource_name = "privacy_policies"
  def not_found_id = "latest"
end
