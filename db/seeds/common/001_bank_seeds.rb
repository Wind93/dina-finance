# frozen_string_literal: true

[
  {
    name: "Joint Stock Commercial Bank for Foreign Trade of Vietnam",
    short_name: "Vietcombank",
    code: "VCB",
    bin: "970436"
  },
  {
    name: "Vietnam Joint Stock Commercial Bank for Industry and Trade",
    short_name: "VietinBank",
    code: "CTG",
    bin: "970411"
  },
  {
    name: "Asia Commercial Joint Stock Bank",
    short_name: "ACB",
    code: "ACB",
    bin: "970422"
  }
].each do |bank|
  Bank.find_or_create_by!(code: bank[:code]) do |b|
    b.name       = bank[:name]
    b.short_name = bank[:short_name]
    b.bin        = bank[:bin]
  end
end
puts "Seeded banks successfully."
