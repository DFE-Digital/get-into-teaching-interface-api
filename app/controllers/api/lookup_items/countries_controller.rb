class API::LookupItems::CountriesController < API::ApplicationController
  def index
    data = Rails.cache.fetch(endpoint_cache_key, **cache_options.to_h) do
      crm_client.lookup_items.countries.all
    end
    render json: data
  end
end
