# Command-line demo for ARA 4350 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4350"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4350.summary(lang)
puts Ara4350.privacy_note(lang)
puts
puts "== Ideas =="
Ara4350::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4350.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4350.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4350.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4350::Task.new("venue", true), Ara4350::Task.new("cake")]
guests = [Ara4350::Guest.new("Ana", 1, true), Ara4350::Guest.new("Bob", 1)]
moments = [Ara4350::Moment.new("19:00", "arrival"), Ara4350::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4350.tasks_done(tasks)}/#{tasks.size} (#{Ara4350.progress(Ara4350.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4350.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4350.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4350.budget_share(195.5, guests.size)}"
puts Ara4350.retrospective(moments, lang)
puts Ara4350.welcome("Allyson", lang)
