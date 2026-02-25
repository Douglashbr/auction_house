class AuctionStatusWorker
  include Sidekiq::Worker
  sidekiq_options queue: :auction_status

  def perform
    AuctionStatusJob.perform_later
  end
end
