# frozen_string_literal: true

module UrlRedirector
  module_function

  ACTION_PATHS = {
    confirm_withdrawal: Configs::Mailer.get_value("confirm_withdrawal_path"),
    cancel_withdrawal: Configs::Mailer.get_value("cancel_withdrawal_path")
  }.with_indifferent_access.freeze

  def client_url_with_params(action, params = nil)
    user_url = Configs::Mailer.get_value("user_url") || "localhost:3000"
    client_url_protocol = Configs::Mailer.get_value("url_protocol") || "https"
    protocol = client_url_protocol == "http" ? URI::HTTP : URI::HTTPS
    language = params.delete(:lang)
    path = language.present? ? "/#{language}#{ACTION_PATHS[action]}" : ACTION_PATHS[action]
    protocol.build({ host: user_url, path: path, query: params.to_param }).to_s
  end
end
