# Command-line demo for ARA 4122 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4122"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4122.summary(lang)
puts Ara4122.privacy_note(lang)
puts
puts "== Ideas =="
Ara4122::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4122.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4122.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4122.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4122::Task.new("venue", true), Ara4122::Task.new("cake")]
guests = [Ara4122::Guest.new("Ana", 1, true), Ara4122::Guest.new("Bob", 1)]
moments = [Ara4122::Moment.new("19:00", "arrival"), Ara4122::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4122.tasks_done(tasks)}/#{tasks.size} (#{Ara4122.progress(Ara4122.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4122.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4122.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4122.budget_share(195.5, guests.size)}"
puts Ara4122.retrospective(moments, lang)
puts Ara4122.welcome("Allyson", lang)
