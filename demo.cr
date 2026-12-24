# Command-line demo for ARA 4043 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara4043"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara4043.summary(lang)
puts Ara4043.privacy_note(lang)
puts
puts "== Ideas =="
Ara4043::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara4043.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Budget categories =="
puts Ara4043.budget_categories(lang).join(", ")
puts
puts "== Etiquette =="
Ara4043.etiquette(lang).each { |tip| puts "* #{tip}" }
puts
tasks = [Ara4043::Task.new("venue", true), Ara4043::Task.new("cake")]
guests = [Ara4043::Guest.new("Ana", 1, true), Ara4043::Guest.new("Bob", 1)]
moments = [Ara4043::Moment.new("19:00", "arrival"), Ara4043::Moment.new("20:30", "toast")]
puts "Tasks: #{Ara4043.tasks_done(tasks)}/#{tasks.size} (#{Ara4043.progress(Ara4043.tasks_done(tasks), tasks.size)}%)"
puts "Guests confirmed: #{Ara4043.confirmed_count(guests)}/#{guests.size}"
puts "Budget total: #{Ara4043.budget_total([120.0, 45.5, 30.0])}"
puts "Per guest: #{Ara4043.budget_share(195.5, guests.size)}"
puts Ara4043.retrospective(moments, lang)
puts Ara4043.welcome("Allyson", lang)
