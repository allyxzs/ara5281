# Command-line demo for ARA 5281 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5281"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5281.summary(lang)
puts Ara5281.privacy_note(lang)
puts
puts "== Ideas =="
Ara5281::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5281.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5281.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5281.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5281::Task.new("venue", true), Ara5281::Task.new("cake")]
guests = [Ara5281::Guest.new("Ana", 1, true), Ara5281::Guest.new("Bob", 1)]
moments = [Ara5281::Moment.new("19:00", "arrival"), Ara5281::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5281.tasks_done(tasks)}/#{tasks.size} (#{Ara5281.progress(Ara5281.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5281.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5281.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5281.budget_share(195.5, guests.size)}"
puts Ara5281.retrospective(moments, lang)
puts Ara5281.welcome("Allyson", lang)
