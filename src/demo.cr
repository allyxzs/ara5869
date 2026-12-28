# Command-line demo for ARA 5869 (Crystal).
# Run with: crystal run src/demo.cr -- [en|pt|es]
require "./ara5869"

lang = ARGV[0]? || "en"
lang = "en" unless %w[en pt es].includes?(lang)

puts Ara5869.summary(lang)
puts Ara5869::FUNC[lang]
puts Ara5869.privacy_note(lang)
puts
puts "== Ideas =="
Ara5869::IDEAS.each { |idea| puts "- #{idea[lang]}" }
puts
puts "== Playbook =="
Ara5869.playbook(lang).each_with_index { |step, i| puts "#{i + 1}. #{step}" }
puts
puts "== Sky notes =="
Ara5869.sky_notes(lang).each { |note| puts "* #{note}" }
puts
puts "Moon illumination at 7.4 days: #{Ara5869.moon_illumination(7.4)}%"
puts "Magnification 1200mm/25mm: #{Ara5869.magnification(1200.0, 25.0)}x"
puts "Exit pupil 200mm at 48x: #{Ara5869.exit_pupil(200.0, 48.0)}mm"
puts "Rule of 500 at 24mm: #{Ara5869.exposure_seconds(24.0)}s"
puts "Bortle 4: #{Ara5869.bortle_label(4, lang)}"
tasks = [Ara5869::Task.new("targets", true), Ara5869::Task.new("gear")]
records = [Ara5869::Record.new("Orion", 1, true), Ara5869::Record.new("Crux", 1)]
moments = [Ara5869::Moment.new("21:00", "start"), Ara5869::Moment.new("23:30", "milky way")]
puts "Tasks: #{Ara5869.tasks_done(tasks)}/#{tasks.size}"
puts "Records checked: #{Ara5869.checked_count(records)}/#{records.size}"
puts Ara5869.retrospective(moments, lang)
