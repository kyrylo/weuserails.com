class WebAppsController < ApplicationController
  include Pageable

  TECH_STACK_GROUPS = %i[
    databases background_job_libraries testing_tools frontend_frameworks
    deployment_tools js_bundlers js_transpilers css_processors css_frameworks
    asset_pipelines template_engines cache_store_implementations
    realtime_frameworks ruby_implementations
  ].freeze

  allow_unauthenticated_access

  def index
    @base_query = Site
      .includes(:categories)
      .where.not(published_at: nil)
      .order(created_at: :desc)

    @results_count = @base_query.count
    set_pagination_params

    @sites = @base_query.offset((@current_page - 1) * @items_per_page).limit(@items_per_page)
  end

  def show
    @site =
      Site.friendly
        .includes(:categories, *TECH_STACK_GROUPS)
        .where.not(published_at: nil)
        .find(params.expect(:id))

    @tech_stack = TECH_STACK_GROUPS.index_with { |group| @site.public_send(group) }.compact_blank

    ordered_sites = Site.where.not(published_at: nil).order(created_at: :desc)
    @prev_site = ordered_sites.where("created_at < ?", @site.created_at).first
    @next_site = ordered_sites.where("created_at > ?", @site.created_at).last

    @similar_sites =
      Site.where.not(id: @site.id)
        .where.not(published_at: nil)
        .joins(:categories)
        .where(categories: { id: @site.categories.pluck(:id) })
        .distinct
        .limit(4)
  end
end
