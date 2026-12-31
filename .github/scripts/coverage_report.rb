# frozen_string_literal: true

# Builds a Markdown coverage report from SimpleCov's output in coverage/.
# Usage: ruby .github/scripts/coverage_report.rb > coverage.md

require "json"

MARKER = "<!-- coverage-report -->"

last_run = JSON.parse(File.read("coverage/.last_run.json"))["result"]
resultset = JSON.parse(File.read("coverage/.resultset.json"))
files = resultset.values.first["coverage"]
root = "#{Dir.pwd}/"

rows = files.filter_map do |path, data|
  lines = data["lines"]
  relevant = lines.compact.size
  next if relevant.zero?

  missed = lines.each_with_index.select { |hits, _| hits == 0 }.map { |_, i| i + 1 }
  next if missed.empty?

  pct = (100.0 * (relevant - missed.size) / relevant).round(2)
  [path.delete_prefix(root), pct, missed]
end.sort_by { |_, pct, _| pct }

puts MARKER
puts "### Test coverage"
puts
puts "| Metric | Coverage |"
puts "|---|---|"
puts "| Line | #{last_run["line"]}% |"
puts "| Branch | #{last_run["branch"]}% |" if last_run["branch"]
puts
if rows.empty?
  puts "Every relevant line is covered."
else
  puts "<details><summary>Files with uncovered lines (#{rows.size})</summary>"
  puts
  puts "| File | Line coverage | Uncovered lines |"
  puts "|---|---|---|"
  rows.each { |file, pct, missed| puts "| `#{file}` | #{pct}% | #{missed.join(", ")} |" }
  puts
  puts "</details>"
end
puts
puts "<sub>Ruby #{RUBY_VERSION} · commit #{ENV.fetch("HEAD_SHA", "local")[0, 7]}</sub>"
