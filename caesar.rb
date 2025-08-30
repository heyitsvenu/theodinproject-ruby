def caesar_cipher(text, shift)
  encrypted = ""

  text.each_char do |char|
    if char =~ /[A-Za-z]/
      base = char =~ /[A-Z]/ ? 'A'.ord : 'a'.ord
      encrypted += ((char.ord - base + shift) % 26 + base).chr
    else
      encrypted += char
    end
  end

  encrypted
end

puts caesar_cipher("Hello World", 1)