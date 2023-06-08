Dir.glob(File.join('capybara-screenshots', "*", File::SEPARATOR)) do |dir|
  screenshots = Dir.glob(File.join(dir, '*')).select { |name| name =~ /.*.png$/ }
  File.open("#{dir}/Screenshots-#{File.basename(dir)}.md", "w") do |file|
    screenshots.each do |screenshot|
      file << "![#{screenshot}](https://raw.githubusercontent.com/wiki/DFE-Digital/npq-registration/#{screenshot})"
    end
  end
end
