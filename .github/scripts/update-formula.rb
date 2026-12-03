require "digest"

name = ENV.fetch("FORMULA")
version = ENV.fetch("VERSION").delete_prefix("v")

abort "Invalid formula" unless name.match?(/\A[a-z0-9-]+\z/)
abort "Invalid version" unless version.match?(/\A\d+\.\d+\.\d+\z/)

path = "Formula/#{name}.rb"
formula = File.read(path)
homepages = formula.scan(/^  homepage "https:\/\/github\.com\/([a-z0-9-]+\/[a-z0-9-]+)"$/i).flatten
abort "Expected one GitHub homepage" unless homepages.length == 1

repository = homepages.first
if ARGV.fetch(0) == "resolve"
  puts "formula=#{name}"
  puts "repository=#{repository}"
  puts "version=#{version}"
  exit
end

abort "Unknown command" unless ARGV[0] == "render"
abort "Repository mismatch" unless ENV.fetch("REPOSITORY") == repository

release_pattern = %r{(/releases/download/v)\d+\.\d+\.\d+(/)}
# 平台列表从公式已有的下载 URL 推导，上游增减平台时无需修改本脚本
platforms = formula.scan(%r{/releases/download/v[\d.]+/#{Regexp.escape(name)}-(.+?)\.tar\.gz"}).flatten.uniq
abort "Expected at least one release URL" if platforms.empty?
release_urls = formula.scan(release_pattern).length
abort "Expected #{platforms.length} release URLs, found #{release_urls}" if release_urls != platforms.length
formula.gsub!(release_pattern, "\\1#{version}\\2")

platforms.each do |platform|
  archive = "assets/#{name}-#{platform}.tar.gz"
  abort "Missing release asset: #{archive}" unless File.exist?(archive)
  digest = Digest::SHA256.file(archive).hexdigest
  url = "https://github.com/#{repository}/releases/download/v#{version}/#{name}-#{platform}.tar.gz"
  pattern = /(url "#{Regexp.escape(url)}")(?:\s+sha256 "[0-9a-f]{64}")?/
  abort "Expected one URL for #{platform}" unless formula.scan(pattern).length == 1

  formula.sub!(pattern) { "#{Regexp.last_match(1)}\n    sha256 \"#{digest}\"" }
end

File.write(path, formula)
