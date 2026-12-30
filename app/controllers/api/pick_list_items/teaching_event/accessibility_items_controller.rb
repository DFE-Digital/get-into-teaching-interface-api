class API::PickListItems::TeachingEvent::AccessibilityItemsController < API::ApplicationController
  def index
    data = Rails.cache.fetch(endpoint_cache_key, **cache_options.to_h) do
      crm_client.pick_list_items.teaching_event.accessibility_items.all
    end
    render json: data
  end
end
