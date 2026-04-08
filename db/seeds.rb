Dir[File.join(Rails.root, 'db', "seeds/#{Rails.env}", '*.rb')].sort.each do |seed|
  load seed
end

Dir[File.join(Rails.root, 'db', "seeds/common", '*.rb')].sort.each do |seed|
  load seed
end
