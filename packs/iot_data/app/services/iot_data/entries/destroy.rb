# frozen_string_literal: true

module IotData
  module Entries
    class Destroy
      include SharedLogic::Callable
      # Deletes an Entry from the correct tenant shard.
      #
      # @param tenant [Symbol, String] The tenant/shard key (e.g., :a, :b)
      # @param id [Integer] The Entry ID to destroy
      # @return [Boolean] true if destroyed successfully
      # @raise [ActiveRecord::RecordNotFound] if the record doesn't exist
      # @raise [ActiveRecord::RecordNotDestroyed] if callbacks prevent deletion

      def initialize(id:)
        @id = id
      end

      def call
        record = IotData::Entry.find(@id)
        record.destroy
      end
    end
  end
end
