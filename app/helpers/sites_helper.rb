module SitesHelper
  def site_favicon(url)
    uri = URI.parse(url)
    uri = URI.parse("https://#{url}") if uri.scheme.nil? && uri.host.nil?
    return if uri.host.blank? || (uri.scheme && !uri.is_a?(URI::HTTP))

    query = { domain: uri.host, sz: 32 }.to_query
    image_tag "https://www.google.com/s2/favicons?#{query}", size: "16x16", alt: "",
      class: "mt-1", loading: "lazy", referrerpolicy: "no-referrer"
  rescue URI::InvalidURIError
    nil
  end
end
