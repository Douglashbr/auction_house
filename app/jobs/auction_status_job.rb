class AuctionStatusJob < ApplicationJob
  queue_as :auction_status

  def perform
    Rails.logger.info "Start checking Auction"
    Auction.find_each do |auction|
      now = Time.current
      should_be_active = now.between?(auction.start_date, auction.end_date)
      if auction.active != should_be_active
        auction.update(active: should_be_active)
      end
    end
    Rails.logger.info "End checking Auction"
  end
end
