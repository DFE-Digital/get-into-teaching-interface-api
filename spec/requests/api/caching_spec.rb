require "rails_helper"

RSpec.describe "API response caching", type: :request do
  include APIHelper

  let(:cache) { ActiveSupport::Cache::MemoryStore.new }
  let(:countries) { double(all: [ { "value" => "countries" } ]) }
  let(:teaching_subjects) { double(all: [ { "value" => "subjects" } ]) }
  let(:path) { api_lookup_items_countries_path(force_cache_miss: false) }

  before do
    allow(Rails).to receive(:cache).and_return(cache)
    allow(CRM::Client).to receive(:new)
      .and_return(double(lookup_items: double(countries:, teaching_subjects:)))
  end

  it "serves repeat requests from the cache" do
    2.times { get(path, headers:) }

    expect(countries).to have_received(:all).once
  end

  it "does not share cache entries between endpoints" do
    get(path, headers:)
    get(api_lookup_items_teaching_subjects_path(force_cache_miss: false), headers:)

    expect(response.parsed_body).to eq([ { "value" => "subjects" } ])
  end

  it "caches different query parameters separately" do
    get(api_lookup_items_countries_path(force_cache_miss: false, a: 1), headers:)
    get(api_lookup_items_countries_path(force_cache_miss: false, a: 2), headers:)

    expect(countries).to have_received(:all).twice
  end

  it "ignores the order of query parameters" do
    get("#{api_lookup_items_countries_path}?force_cache_miss=false&a=1&b=2", headers:)
    get("#{api_lookup_items_countries_path}?b=2&a=1&force_cache_miss=false", headers:)

    expect(countries).to have_received(:all).once
  end

  it "refreshes the normal cache entry when force_cache_miss is true" do
    get(path, headers:)
    allow(countries).to receive(:all).and_return([ { "value" => "refreshed" } ])

    get(api_lookup_items_countries_path(force_cache_miss: true), headers:)
    get(path, headers:)

    expect(response.parsed_body).to eq([ { "value" => "refreshed" } ])
  end

  it "does not cache nil responses" do
    allow(countries).to receive(:all).and_return(nil)

    2.times { get(path, headers:) }

    expect(countries).to have_received(:all).twice
  end

  it "passes the expiry and race condition options to the cache" do
    allow(cache).to receive(:fetch).and_call_original

    get(path, headers:)

    expect(cache).to have_received(:fetch).with(
      a_string_starting_with("/api/lookup_items/countries?"),
      hash_including(expires_in: 2.hours, skip_nil: true, race_condition_ttl: 10.seconds),
    )
  end
end
