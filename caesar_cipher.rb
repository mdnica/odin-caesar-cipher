#!/usr/bin/env ruby

def caesar_cipher(string, shift)
  shift = shift % 26
  result = ""

  string.each_char do |char|
    if char.match(/[a-z]/)
      new_char = ((char.ord - 'a'.ord + shift) % 26 + 'a'.ord).chr
      result << new_char

    elsif char.match(/[A-Z]/)
      new_char = ((char.ord - 'A'.ord + shift) % 26 + 'A'.ord).chr
      result << new_char

    else
      result << char
    end
  end

  result
end

puts caesar_cipher("What a string!", 5)
