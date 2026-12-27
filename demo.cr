# Command-line demo for ARA 5488 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5488"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5488.summary(lang)
puts Ara5488.privacy_note(lang)
puts
puts "== Ideas =="
Ara5488::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5488.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5488.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5488.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5488::Task.new("venue", true), Ara5488::Task.new("cake")]
guests = [Ara5488::Guest.new("Ana", 1, true), Ara5488::Guest.new("Bob", 1)]
moments = [Ara5488::Moment.new("19:00", "arrival"), Ara5488::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5488.tasks_done(tasks)}/#{tasks.size} (#{Ara5488.progress(Ara5488.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5488.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5488.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5488.budget_share(195.5, guests.size)}"
puts Ara5488.retrospective(moments, lang)
puts Ara5488.welcome("Allyson", lang)
