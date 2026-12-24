# Creates one page per entry of _data/apps.yml; the compatibility list finds them by their layout.
class AppPages < Jekyll::Generator
  def generate(site)
    site.data["apps"].each do |app|
      page = Jekyll::PageWithoutAFile.new(site, site.source, "apps", "#{Jekyll::Utils.slugify(app["title"])}.html")
      page.data.merge!(app)
      site.pages << page
    end
  end
end
