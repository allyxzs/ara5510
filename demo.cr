# Command-line demo for ARA 5510 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5510"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5510.summary(lang)
puts Ara5510.privacy_note(lang)
puts
puts "== Ideas =="
Ara5510::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5510.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5510.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5510.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5510::Task.new("venue", true), Ara5510::Task.new("cake")]
guests = [Ara5510::Guest.new("Ana", 1, true), Ara5510::Guest.new("Bob", 1)]
moments = [Ara5510::Moment.new("19:00", "arrival"), Ara5510::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5510.tasks_done(tasks)}/#{tasks.size} (#{Ara5510.progress(Ara5510.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5510.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5510.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5510.budget_share(195.5, guests.size)}"
puts Ara5510.retrospective(moments, lang)
puts Ara5510.welcome("Allyson", lang)
