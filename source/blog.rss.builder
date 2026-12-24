xml.instruct! :xml, :version => '1.0'
xml.rss :version => "2.0",  'xmlns:atom' => "http://www.w3.org/2005/Atom" do
  xml.channel do
    site_url = "#{config.url_root}/"
    xml.title "Blog - Padrino Ruby Web Framework"
    xml.description "Blog - Padrino Ruby Web Framework"
    xml.link site_url
    xml.tag! 'atom:link', :href => "#{config.url_root}/blog.rss", :rel => 'self', :type => 'application/rss+xml'
    blog.articles[0..5].each do |article|
      xml.item do
        xml.title article.title
        xml.link URI.join(site_url, article.url)
        xml.description article.body
        xml.pubDate article.date.to_date.rfc822
        # Stays http: readers show a post again when its guid changes.
        xml.guid URI.join('http://padrinorb.com/', article.url)
      end
    end
  end
end
