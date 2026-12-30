class API::PickListItems::PhoneCall::ChannelsController < API::ApplicationController
  def index
    data = Rails.cache.fetch(endpoint_cache_key, **cache_options.to_h) do
      crm_client.pick_list_items.phone_call.channels.all
    end
    render json: data
  end
end
