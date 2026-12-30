class API::PickListItems::ServiceSubscription::TypesController < API::ApplicationController
  def index
    data = Rails.cache.fetch(endpoint_cache_key, **cache_options.to_h) do
      crm_client.pick_list_items.service_subscription.types.all
    end
    render json: data
  end
end
