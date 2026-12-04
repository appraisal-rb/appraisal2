# frozen_string_literal: true

require "fileutils"
require "tmpdir"
require "appraisal"

setup do
  @tmpdir = Dir.mktmpdir("appraisal2-duel")
  @root_gemfile = File.join(@tmpdir, "Gemfile")
  File.write(@root_gemfile, <<~GEMFILE)
    source "https://rubygems.org"
    gem "rake", "~> 13.0"
    gem "rspec", "~> 3.13"
    group :development do
      gem "rubocop", "~> 1.70"
    end
  GEMFILE

  @appraisals_source = (1..12).map do |index|
    <<~APPRAISAL
      appraise "suite_#{index}" do
        gem "activesupport", "~> 7.#{index % 3}"
        gem "json", ">= 2.#{index}"
        eval_gemfile "gemfiles/modular/suite_#{index}.gemfile"
      end
    APPRAISAL
  end.join("\n")

  @base_gemfile = Appraisal::Gemfile.new
  @base_gemfile.load(@root_gemfile)
end

teardown { FileUtils.rm_rf(@tmpdir) if @tmpdir && Dir.exist?(@tmpdir) }

duel "gemfile: parse and render Gemfile DSL" do
  gemfile = Appraisal::Gemfile.new
  gemfile.load(@root_gemfile)
  gemfile.to_s
end

duel "appraisal: evaluate 12 appraisals and render gemfiles" do
  appraisals = []
  (1..12).each do |index|
    appraisal = Appraisal::Appraisal.new("suite_#{index}", @base_gemfile)
    appraisal.gem "activesupport", "~> 7.#{index % 3}"
    appraisal.gem "json", ">= 2.#{index}"
    appraisal.eval_gemfile "gemfiles/modular/suite_#{index}.gemfile"
    appraisals << appraisal.gemfile.to_s
  end
  appraisals
end
