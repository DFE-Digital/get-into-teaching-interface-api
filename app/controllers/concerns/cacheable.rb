module Cacheable
  extend ActiveSupport::Concern

  CacheOptions = Data.define(:expires_in, :force, :skip_nil, :race_condition_ttl)

  included do
    def cache_options(expires_in: nil)
      CacheOptions.new(
        expires_in: expires_in || cache_expires_in,
        force: force_cache_miss?,
        skip_nil: true,
        race_condition_ttl: 10.seconds,
      )
    end

    def endpoint_cache_key
      query = request.query_parameters.except("force_cache_miss").to_query
      "#{request.path}?#{query}&new_integration=#{new_integration_active?}"
    end
  end

  private

  def cache_expires_in
    2.hours
  end

  def force_cache_miss?
    force_cache_miss_param = params.fetch(:force_cache_miss, Rails.env.local?)
    ActiveModel::Type::Boolean.new.cast(force_cache_miss_param)
  end
end
