# frozen_string_literal: true

module BalanceMethods
  extend ActiveSupport::Concern

  def free_balance
    balance.to_d - locked_balance.to_d
  end

  def change_balance!(amount, source_action, event_data: event_data, context: nil, create_event: true, background: true)
    old_balance = balance
    self.balance += amount.to_d
    save!(context: context)

    if balance != (old_balance + amount.to_d).round(6)
      puts "[Error] Cannot change balance: BankAccount ID: #{id} - Amount: #{amount} - Old balance: #{old_balance} - New balance: #{balance}"
      raise ErrorHandlers::Unprocessable, I18n.t("bank_accounts.balance.not_enough")
    end

    params = params_balance_log(amount, event_data, old_balance, source_action)
    if create_event
      return SaveBankAccountLogsJob.new.perform(params) unless background
      SaveBankAccountLogsJob.perform_async(params)
    end
  end

  def lock_balance!(locked_amount, transaction_id, context: nil)
    change_locked_balance!(context: context) do
      locked_amount = locked_amount.to_d.round(6)
      self.locked_balance += locked_amount.to_d
      self.locked_balance_details = {} unless locked_balance_details
      self.locked_balance_details[transaction_id.to_s] = locked_balance_details[transaction_id.to_s].to_d + locked_amount.to_d
    end
  end

  def release_locked_balance_withdrawal!(unlocked_amount, source_action, transaction_id: transaction_id,
                                         event_data: event_data, context: nil, background: true)
    change_locked_balance!(context: context) do
      unlocked_amount = unlocked_amount.to_d.round(6)
      self.locked_balance -= unlocked_amount.to_d
      change_balance!(-unlocked_amount, source_action, event_data: event_data, background: background)
      remain_locked_balance = locked_balance_details[transaction_id.to_s].to_d - unlocked_amount.to_d
      if remain_locked_balance.positive?
        self.locked_balance_details[transaction_id.to_s] = remain_locked_balance
      else
        self.locked_balance_details.delete(transaction_id.to_s)
      end
    end
  end

  def release_cancel_locked_balance_withdrawal!(unlocked_amount, transaction_id, context: nil)
    change_locked_balance!(context: context) do
      unlocked_amount = unlocked_amount.to_d.round(6)
      if locked_balance_details.empty? or self.locked_balance < unlocked_amount
        self.locked_balance = 0
      else
        self.locked_balance -= unlocked_amount.to_d
      end
      self.locked_balance_details.delete(transaction_id.to_s)
    end
  end

  def release_locked_balance!(released_ratio, transaction_id, full_release: false, context: nil)
    change_locked_balance!(context: context) do
      unlocked_amount = (locked_balance_details[transaction_id.to_s].try(:to_d) || 0) * released_ratio.to_d
      return if unlocked_amount == 0

      self.locked_balance_details.delete(transaction_id.to_s) if full_release
      if locked_balance_details.empty? or self.locked_balance < unlocked_amount
        self.locked_balance = 0
      else
        self.locked_balance -= unlocked_amount.to_d
      end
    end
  end

  private

  def change_locked_balance!(context: nil)
    yield
    save!(context: context)
  end

  def params_balance_log(amount, event_data, old_balance, source_action)
    Hash(event_data).slice(:source_object_id)
                    .merge(source_action: source_action,
                           bank_account_id: id,
                           amount: amount,
                           old_balance: old_balance,
                           new_balance: balance)
  end
end
