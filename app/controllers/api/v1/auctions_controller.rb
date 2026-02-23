module Api
  module V1
    class AuctionsController < ApplicationController
      before_action :set_auction, only: [ :show, :update, :destroy ]

      def index
        auctions = Auction.all
        render json: auctions
      end

      def show
        render json: @auction
      end

      def create
        auction = Auction.new(auction_params)
        if auction.save
          render json: auction, status: :created
        else
          render json: { errors: auction.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def update
        if @auction.update(auction_params)
          render json: @auction
        else
          render json: { errors: @auction.errors.full_messages }, status: :unprocessable_entity
        end
      end

      def destroy
        @auction.destroy
        head :no_content
      end

      private

      def set_auction
        @auction = Auction.find(params[:id])
      end

      def auction_params
        params.require(:auction).permit(:name, :start_date, :end_date, :active)
      end
    end
  end
end
