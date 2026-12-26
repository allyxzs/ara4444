# Command-line demo for ARA 4444 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4444"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4444.summary(lang)
puts Ara4444.privacy_note(lang)
puts
puts "== Ideas =="
Ara4444::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4444.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4444.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4444.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4444::Task.new("venue", true), Ara4444::Task.new("cake")]
guests = [Ara4444::Guest.new("Ana", 1, true), Ara4444::Guest.new("Bob", 1)]
moments = [Ara4444::Moment.new("19:00", "arrival"), Ara4444::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4444.tasks_done(tasks)}/#{tasks.size} (#{Ara4444.progress(Ara4444.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4444.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4444.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4444.budget_share(195.5, guests.size)}"
puts Ara4444.retrospective(moments, lang)
puts Ara4444.welcome("Allyson", lang)
