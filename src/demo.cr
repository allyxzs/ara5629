# Command-line demo for ARA 5629 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5629"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5629.summary(lang)
puts Ara5629.privacy_note(lang)
puts
puts "== Ideas =="
Ara5629::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5629.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5629.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5629.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5629::Task.new("venue", true), Ara5629::Task.new("cake")]
guests = [Ara5629::Guest.new("Ana", 1, true), Ara5629::Guest.new("Bob", 1)]
moments = [Ara5629::Moment.new("19:00", "arrival"), Ara5629::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5629.tasks_done(tasks)}/#{tasks.size} (#{Ara5629.progress(Ara5629.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5629.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5629.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5629.budget_share(195.5, guests.size)}"
puts Ara5629.retrospective(moments, lang)
puts Ara5629.welcome("Allyson", lang)
