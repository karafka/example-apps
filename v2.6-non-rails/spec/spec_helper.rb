# frozen_string_literal: true

$LOAD_PATH.unshift(File.dirname(__FILE__))
$LOAD_PATH.unshift(File.join(File.dirname(__FILE__), '..', 'lib'))

ENV['KARAFKA_ENV'] ||= 'test'

%w[
  rubygems
  rake
  logger
  ostruct
  karafka
  karafka/testing/rspec/helpers
].each(&method(:require))

require 'byebug' unless defined?(JRUBY_VERSION)

# Coverage runs only on Ruby 4.1. The Gemfile does not install SimpleCov on other versions
if RUBY_ENGINE == 'ruby' && RUBY_VERSION.start_with?('4.1.')
  require 'simplecov'

  # Don't include unnecessary stuff into rcov
  SimpleCov.start do
    skip '/vendor/'
    skip '/gems/'
    skip '/.bundle/'
    skip '/doc/'
    skip '/spec/'
    skip '/config/'
    skip '/tasks'
    merge_timeout 600
  end
end

RSpec.configure do |config|
  config.disable_monkey_patching!
  config.order = :random
  config.include Karafka::Testing::RSpec::Helpers

  config.expect_with :rspec do |expectations|
    expectations.include_chain_clauses_in_custom_matcher_descriptions = true
  end
end

require './karafka'
