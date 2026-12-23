# 국문 페이지가 /kr/ 아래에 있을 때의 옛 주소로 들어오면 새 주소로 보낸다.
# 예: /kr/members/ → /members/, /kr/projects/2025-mdmi-mapping/ → /projects/2025-mdmi-mapping/

module LegacyKrRedirects
  class Generator < Jekyll::Generator
    safe true
    priority :low

    def generate(site)
      collection = site.collections["projects_kr"]
      items = site.pages.select { |page| page.data["lang"] == "kr" }
      items += collection.docs if collection

      items.map(&:url).uniq.each do |url|
        path = "#{site.config["baseurl"]}#{url}"
        page = Jekyll::PageWithoutAFile.new(site, site.source, File.join("kr", url), "index.html")
        page.data["layout"] = nil
        page.data["sitemap"] = false
        page.content = <<~HTML
          <!doctype html>
          <html lang="ko">
            <head>
              <meta charset="utf-8">
              <title>#{path}</title>
              <link rel="canonical" href="#{site.config["url"]}#{path}">
              <meta http-equiv="refresh" content="0; url=#{path}">
            </head>
            <body><a href="#{path}">#{path}</a></body>
          </html>
        HTML
        site.pages << page
      end
    end
  end
end
