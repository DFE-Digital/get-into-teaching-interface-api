class API::PickListItems::Candidate::HasQualifiedTeacherStatusesController < API::ApplicationController
  def index
    data = Rails.cache.fetch(endpoint_cache_key, **cache_options.to_h) do
      crm_client.pick_list_items.candidate.has_qualified_teacher_statuses.all
    end
    render json: data
  end
end
