class API::TeachingEventBuildingsController < API::ApplicationController
  def index
    data = Rails.cache.fetch(endpoint_cache_key, **cache_options.to_h) do
      crm_client.teaching_event_buildings.all
    end
    render json: data
  end
end
