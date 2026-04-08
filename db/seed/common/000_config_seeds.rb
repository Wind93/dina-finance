system_config = 'Configs::System'
mailer_config = 'Configs::Mailer'
[
  {
    type: system_config,
    name: 'friendly_token_length',
    value: 32,
    value_type: :numeric
  },
  {
    type: mailer_config,
    name: 'confirm_withdrawal_path',
    value: '/withdrawals/confirm',
    value_type: :string
  },
  {
    type: mailer_config,
    name: 'cancel_withdrawal_path',
    value: '/withdrawals/cancel',
    value_type: :string
  },
  {
    type: mailer_config,
    name: 'user_url',
    value: '',
    value_type: :string
  },
  {
    type: mailer_config,
    name: 'url_protocol',
    value: 'https',
    value_type: :string
  }
].each do |config|
  unless Config.exists?(name: config[:name], type: config[:type])
    Config.create(config)
    puts "config: #{config[:name]} created"
  end
end

puts 'Configs created'


