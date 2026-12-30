class API::PrivacyPoliciesController < API::ApplicationController
  def show
    data = Rails.cache.fetch(endpoint_cache_key, **cache_options.to_h) do
      crm_client.privacy_policies.find(params[:id])
    end
    render json: data
  end
end
