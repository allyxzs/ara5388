# Command-line demo for ARA 5388 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5388"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5388.summary(lang)
puts Ara5388.privacy_note(lang)
puts
puts "== Ideas =="
Ara5388::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5388.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara5388.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara5388.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara5388::Task.new("venue", true), Ara5388::Task.new("cake")]
guests = [Ara5388::Guest.new("Ana", 1, true), Ara5388::Guest.new("Bob", 1)]
moments = [Ara5388::Moment.new("19:00", "arrival"), Ara5388::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara5388.tasks_done(tasks)}/#{tasks.size} (#{Ara5388.progress(Ara5388.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara5388.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara5388.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara5388.budget_share(195.5, guests.size)}"
puts Ara5388.retrospective(moments, lang)
puts Ara5388.welcome("Allyson", lang)
