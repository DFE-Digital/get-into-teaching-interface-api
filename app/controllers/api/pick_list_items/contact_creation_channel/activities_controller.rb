class API::PickListItems::ContactCreationChannel::ActivitiesController < API::ApplicationController
  def index
    data = Rails.cache.fetch(endpoint_cache_key, **cache_options.to_h) do
      crm_client.pick_list_items.contact_creation_channel.activities.all
    end
    render json: data
  end
end
