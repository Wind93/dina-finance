# frozen_string_literal: true

class AllowlistJwt < ApplicationRecord
  enum :token_type, { confirm_withdraw: 1 }
  encrypts :token
end
