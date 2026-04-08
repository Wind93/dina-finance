class SaveBankAccountLogsJob
  include Sidekiq::Job
  sidekiq_options queue: "default", retry: 3

  def perform(*args)
    # Do something
  end
end
