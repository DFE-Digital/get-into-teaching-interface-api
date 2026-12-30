class API::PickListItems::Candidate::AdviserRequirementsController < API::ApplicationController
  def index
    data = Rails.cache.fetch(endpoint_cache_key, **cache_options.to_h) do
      crm_client.pick_list_items.candidate.adviser_requirements.all
    end
    render json: data
  end
end
