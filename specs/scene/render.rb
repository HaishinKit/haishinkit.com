#!/usr/bin/env ruby
# Render the RFCXML sources with xml2rfc, then add local project navigation only.
require 'tmpdir'
root = __dir__
compiler = ENV.fetch('XML2RFC', 'xml2rfc')
Dir.mktmpdir('haishinkit-scene-rfc') do |directory|
  [['', 'index.html', 'Draft date:'], ['-ja', 'review-ja.html', '草稿日付:']].each do |suffix, output, label|
    source = "draft-haishinkit-scene-format-00#{suffix}.xml"
    rendered = File.join(directory, output)
    abort 'RFCXML validation/render failed.' unless system(compiler, '--html', '--no-network', '--out', rendered, File.join(root, source))
    html = File.read(rendered)
    html.sub!('lang="en"', 'lang="ja"') if suffix == '-ja'
    html.sub!('<dt class="label-published">Published:</dt>', "<dt class=\"label-published\">#{label}</dt>")
    html.gsub!(/<link[^>]*rel="license"[^>]*>/, '')
    html.sub!('</head>', '<meta name="robots" content="noindex,nofollow"><link rel="icon" href="/haishinkit-icon.png" type="image/png"></head>')
    navigation = '<nav class="project-nav" aria-label="Draft navigation"><a href="/">HaishinKit</a><a href="index.html">English draft</a><a href="review-ja.html" lang="ja">日本語確認稿</a><a href="' + source + '">RFCXML source</a></nav>'
    html.sub!(/(<body[^>]*>)/, '\1' + navigation)
    html.gsub!("content: 'Internet-Draft'", "content: 'HaishinKit Draft'")
    File.write(File.join(root, output), html.lines.map(&:rstrip).join("\n") + "\n")
  end
end
