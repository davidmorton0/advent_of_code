# frozen_string_literal: true

class Processor

  KEYS = %w[ecl pid eyr hcl byr iyr hgt]
  EYE_COLORS = %w[amb blu brn gry grn hzl oth]

  def initialize(data)
    @data = data

    raise 'No data provided' unless data&.any?
  end

  def call
    process_data
  end

  private

  attr_reader :data, :key

  def process_data
    valid_passports = 0
    data.map do |item|
      valid_passports += 1 if validate_passport(item)
    end
    valid_passports
  end

  def validate_passport(passport)
    KEYS.inject(true) do |result, key|
      return false unless passport[key]

      result && self.send("validate_#{key}", passport[key])
    end
  end

  def validate_ecl(*args)
    EYE_COLORS.include?(args.first)
  end

  def validate_pid(*args)
    args.first.match /^\d{9}$/
  end

  def validate_eyr(*args)
    value = args.first
    value.match(/^\d{4}$/) && value.to_i >= 2020 && value.to_i <= 2030
  end

  def validate_hcl(*args)
    args.first.match(/^\#[0-9a-f]{6}$/)
  end

  def validate_byr(*args)
    value = args.first
    value.match(/^\d{4}$/) && value.to_i >= 1920 && value.to_i <= 2002
  end

  def validate_iyr(*args)
    value = args.first
    value.match(/^\d{4}$/) && value.to_i >= 2010 && value.to_i <= 2020
  end

  def validate_hgt(*args)
    value = args.first
    match_data = value.match(/^(\d{2,3})(in|cm)$/)
    return false unless match_data

    if match_data[2] == 'in'
      measurement = match_data[1].to_i
      measurement >= 59 && measurement <= 76
    elsif match_data[2] == 'cm'
      measurement = match_data[1].to_i
      measurement >= 150 && measurement <= 193  
    end
  end
end
