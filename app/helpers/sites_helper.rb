module SitesHelper
  def website_uri(url)
    uri = URI.parse(url)
    uri = URI.parse("https://#{url.delete_prefix("//")}") unless uri.scheme
    uri if uri.is_a?(URI::HTTP) && uri.host.present?
  rescue URI::InvalidURIError
    nil
  end

  def site_favicon(url)
    uri = website_uri(url)
    return unless uri

    query = { domain: uri.host, sz: 32 }.to_query
    image_tag "https://www.google.com/s2/favicons?#{query}", size: "16x16", alt: "",
      class: "mt-1", loading: "lazy", referrerpolicy: "no-referrer"
  end
end
