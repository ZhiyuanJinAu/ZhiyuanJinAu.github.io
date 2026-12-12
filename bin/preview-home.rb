# Render only the phase 2 homepage when the full theme bundle isn't installed.
require "liquid"
require "yaml"
require "fileutils"

Dir.chdir(File.expand_path("..", __dir__))
source = File.read("_pages/about.html").split("---", 3).last
data = { "manuscripts" => YAML.load_file("_data/manuscripts.yml") }
html = Liquid::Template.parse(source).render!("site" => { "data" => data })
FileUtils.mkdir_p("_site/assets/pdf")
FileUtils.cp_r("assets/portfolio", "_site/assets")
FileUtils.cp("assets/pdf/ZhiyuanJin_CV.pdf", "_site/assets/pdf")
File.write("_site/index.html", html)
