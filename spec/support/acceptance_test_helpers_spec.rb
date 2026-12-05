# frozen_string_literal: true

require "tmpdir"

RSpec.describe AcceptanceTestHelpers, :appraisal_fixture => false, :dummy_gems => false do
  include described_class

  describe "#setup_acceptance_fixture" do
    it "does not prepare dummy gems or bundle fixtures without opt-in metadata" do
      allow(self).to receive(:build_default_dummy_gems)
      allow(self).to receive(:copy_default_stage_template)
      allow(self).to receive(:add_binstub_path)

      send(:setup_acceptance_fixture, {})

      expect(self).not_to have_received(:build_default_dummy_gems)
      expect(self).not_to have_received(:copy_default_stage_template)
      expect(self).not_to have_received(:add_binstub_path)
    end

    it "prepares the cached bundle fixture and dummy gems when metadata opts in" do
      allow(self).to receive(:build_default_dummy_gems)
      allow(self).to receive(:copy_default_stage_template)
      allow(self).to receive(:add_binstub_path)

      send(:setup_acceptance_fixture, {:appraisal_fixture => true, :dummy_gems => true})

      expect(self).to have_received(:build_default_dummy_gems)
      expect(self).to have_received(:copy_default_stage_template)
      expect(self).to have_received(:add_binstub_path)
    end

    it "selects the fixture gem home after building dummy gems" do
      allow(self).to receive(:build_default_dummy_gems)
      allow(self).to receive(:use_fixture_gem_home)

      send(:setup_acceptance_fixture, {:dummy_gems => true})

      expect(self).to have_received(:build_default_dummy_gems).ordered
      expect(self).to have_received(:use_fixture_gem_home).ordered
    end
  end

  describe "#add_binstub_path" do
    it "prepends the fixture bin directory using the platform path separator" do
      original_path = ENV["PATH"]
      fixture_directory = File.join(Dir.pwd, "tmp", "acceptance-fixture")
      allow(self).to receive(:current_directory).and_return(fixture_directory)

      begin
        ENV["PATH"] = "existing-path"
        send(:add_binstub_path)

        expect(ENV.fetch("PATH").split(File::PATH_SEPARATOR)).to eq([
          File.join(fixture_directory, "bin"),
          "existing-path"
        ])
      ensure
        ENV["PATH"] = original_path
      end
    end
  end

  describe "#skip_jruby_acceptance_example" do
    it "skips before fixture setup when the example opts out of JRuby" do
      stub_const("RUBY_ENGINE", "jruby")
      example = instance_double(RSpec::Core::Example, :metadata => {:skip_on_jruby => true})

      expect(self).to receive(:skip).with(/intentionally skipped on JRuby/)

      send(:skip_jruby_acceptance_example, example)
    end

    it "does not skip an example without the JRuby opt-out" do
      stub_const("RUBY_ENGINE", "jruby")
      example = instance_double(RSpec::Core::Example, :metadata => {})

      expect(self).not_to receive(:skip)

      send(:skip_jruby_acceptance_example, example)
    end
  end

  describe "#jruby_subprocess_opts" do
    it "appends --dev to JRUBY_OPTS on JRuby without duplicating it" do
      stub_const("RUBY_ENGINE", "jruby")

      expect(send(:jruby_subprocess_opts, "-J-Xmx1280m")).to eq("-J-Xmx1280m --dev")
      expect(send(:jruby_subprocess_opts, "-J-Xmx1280m --dev")).to eq("-J-Xmx1280m --dev")
      expect(send(:jruby_subprocess_opts, nil)).to eq("--dev")
    end

    it "leaves JRUBY_OPTS unchanged on MRI" do
      stub_const("RUBY_ENGINE", "ruby")

      expect(send(:jruby_subprocess_opts, "-J-Xmx1280m")).to eq("-J-Xmx1280m")
    end
  end

  describe "#install_test_binstub_gem_path_prelude" do
    it "pins generated test binstubs to the harness-selected Bundler version" do
      FileUtils.mkdir_p(File.join(Dir.pwd, "tmp"))

      Dir.mktmpdir("binstub", File.join(Dir.pwd, "tmp")) do |dir|
        binstub = File.join(dir, "appraisal")
        File.write(binstub, <<-RUBY.strip_heredoc)
          #!/usr/bin/env ruby
          require "pathname"
          bundle_binstub = File.expand_path("../bundle", __FILE__)
          load(bundle_binstub)
          require "rubygems"
          require "bundler/setup"
          load Gem.bin_path("appraisal2", "appraisal")
        RUBY

        install_test_binstub_gem_path_prelude(dir)

        contents = File.read(binstub)
        bundler_pin_index = contents.index('ENV["BUNDLER_VERSION"] = ENV["APPRAISAL_TEST_BUNDLER_VERSION"]')
        bundle_binstub_load_index = contents.index("load(bundle_binstub)")

        expect(contents).to include('ENV["BUNDLE_VERSION"] = ENV["APPRAISAL_TEST_BUNDLER_VERSION"]')
        expect(bundler_pin_index).to be < bundle_binstub_load_index
      end
    end
  end

  describe "#command_part_with_test_bundler" do
    it "invokes the harness-selected Bundler with an explicit subprocess environment" do
      stub_env("APPRAISAL_TEST_BUNDLER_VERSION" => "4.0.18")

      process_env, command = send(
        :command_part_with_test_bundler,
        "BUNDLE_LOCKFILE=gemfiles/bundler_locked.gemfile.lock bundle install --gemfile gemfiles/bundler_locked.gemfile",
        "4.0.18"
      )

      expect(process_env["BUNDLE_LOCKFILE"]).to eq("gemfiles/bundler_locked.gemfile.lock")
      expect(command).to start_with(RbConfig.ruby, "-e")
      expect(command[2]).to include("Gem.bin_path")
      expect(command[2]).to include("4.0.18")
      expect(command).to end_with("install", "--gemfile", "gemfiles/bundler_locked.gemfile")
    end
  end

  describe "#run_test_command" do
    it "tries the next command when a shell fallback is declared" do
      stub_env("APPRAISAL_TEST_BUNDLER_VERSION" => nil)

      output, status = send(
        :run_test_command,
        "#{RbConfig.ruby} -e 'exit 1' || #{RbConfig.ruby} -e 'puts :fallback'"
      )

      expect(status).to be_success
      expect(output).to include("fallback")
    end
  end

  describe "#restore_environment_variables" do
    it "restores GEM_HOME after fixture gem setup changes it" do
      original_gem_home = ENV["GEM_HOME"]
      ENV["GEM_HOME"] = "/original/gem/home"

      begin
        save_environment_variables
        ENV["GEM_HOME"] = TMP_GEM_ROOT
        restore_environment_variables

        expect(ENV["GEM_HOME"]).to eq("/original/gem/home")
      ensure
        ENV["GEM_HOME"] = original_gem_home
      end
    end
  end

  describe "#setup_gem_path_for_local_install" do
    it "keeps the repository for the Bundler running the test process" do
      original_gem_path = ENV["GEM_PATH"]
      begin
        active_bundler = instance_double(Gem::Specification, :base_dir => "/active/bundler")
        allow(Gem.loaded_specs).to receive(:[]).with("bundler").and_return(active_bundler)
        allow(Gem).to receive_messages(:dir => "/system/gems", :path => [])

        send(:setup_gem_path_for_local_install)

        expect(ENV.fetch("GEM_PATH").split(File::PATH_SEPARATOR)).to include("/active/bundler")
      ensure
        ENV["GEM_PATH"] = original_gem_path
      end
    end
  end

  describe "#setup_isolated_bundler_environment" do
    it "preserves the shared Bundler cache while isolating project configuration" do
      original_environment = ENV.to_hash

      Dir.mktmpdir("isolated-bundler") do |directory|
        begin
          allow(self).to receive(:current_directory).and_return(directory)
          ENV["HOME"] = "/shared/home"
          ENV["BUNDLE_USER_CACHE"] = "/shared/bundler-cache"

          send(:setup_isolated_bundler_environment)

          expect(ENV["HOME"]).to eq("/shared/home")
          expect(ENV["BUNDLE_USER_CACHE"]).to eq("/shared/bundler-cache")
          expect(ENV["BUNDLE_APP_CONFIG"]).to eq(File.join(directory, ".bundle"))
        ensure
          ENV.replace(original_environment)
        end
      end
    end

    it "routes gem.coop fixture sources through RubyGems.org" do
      original_environment = ENV.to_hash

      Dir.mktmpdir("isolated-bundler") do |directory|
        begin
          allow(self).to receive(:current_directory).and_return(directory)

          send(:setup_isolated_bundler_environment)

          expect(ENV[AcceptanceTestHelpers::GEM_COOP_MIRROR_ENV]).to eq("https://rubygems.org")
        ensure
          ENV.replace(original_environment)
        end
      end
    end
  end

  describe "#build_default_gemfile" do
    it "does not import a Bundler version from the outer test bundle" do
      Dir.mktmpdir("default-stage") do |directory|
        allow(self).to receive(:current_directory).and_return(directory)
        allow(self).to receive(:copy_appraisal2_to_test_directory)
        allow(self).to receive(:run)
        allow(self).to receive(:install_test_binstub_gem_path_prelude)

        send(:build_default_gemfile)

        contents = File.read(File.join(directory, "Gemfile"))
        expect(contents).to include("source 'https://rubygems.org'")
        expect(contents).to include("gem 'appraisal2', :path => './appraisal2'")
        expect(contents).not_to include("gem 'bundler'")
      end
    end

    it "generates only the Appraisal2 binstub" do
      Dir.mktmpdir("default-stage") do |directory|
        allow(self).to receive(:current_directory).and_return(directory)
        allow(self).to receive(:copy_appraisal2_to_test_directory)
        allow(self).to receive(:run)
        allow(self).to receive(:install_test_binstub_gem_path_prelude)

        send(:build_default_gemfile)

        expect(self).to have_received(:run).with("bundle binstubs appraisal2")
        expect(self).not_to have_received(:run).with("bundle binstubs --all")
      end
    end
  end
end
