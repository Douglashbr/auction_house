class TesteJob < ApplicationJob
  queue_as :default

  def perform
    Rails.logger.info "Job executou!"
  end
end
