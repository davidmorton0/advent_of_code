#!/usr/bin/env ruby
# frozen_string_literal: true

Dir[File.join(__dir__, '..', 'lib', '*.rb')].each { |file| require file }

Main.new('input.txt').call