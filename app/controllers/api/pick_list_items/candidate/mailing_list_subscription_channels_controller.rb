class API::PickListItems::Candidate::MailingListSubscriptionChannelsController < API::ApplicationController
  def index
    data = Rails.cache.fetch(endpoint_cache_key, **cache_options.to_h) do
      crm_client.pick_list_items.candidate.mailing_list_subscription_channels.all
    end
    render json: data
  end
end
