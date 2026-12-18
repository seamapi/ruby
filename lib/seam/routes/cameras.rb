# frozen_string_literal: true

require "seam/action_attempt_resolver"

module Seam
  module Clients
    class Cameras
      def initialize(client:, defaults:)
        @client = client
        @defaults = defaults
      end

      def live_views
        @live_views ||= Seam::Clients::CamerasLiveViews.new(client: @client, defaults: @defaults)
      end

      # Retrieves a short video clip captured for a camera event. Use the returned action attempt to track provider-hosted media retrieval.
      # @param event_id [String] ID of the camera event whose clip you want to retrieve.
      # @return [Seam::Resources::ActionAttempt] OK
      def get_clip(event_id:, wait_for_action_attempt: nil)
        res = @client.post("/cameras/get_clip", {event_id: event_id}.compact)

        wait_for_action_attempt = wait_for_action_attempt.nil? ? @defaults.wait_for_action_attempt : wait_for_action_attempt

        Seam::ActionAttemptResolver.resolve(Seam::Resources::ActionAttempt.from_http_response(res, "action_attempt", "/cameras/get_clip"), @client, wait_for_action_attempt)
      end

      # Retrieves a representative still image captured for a camera event. Use the returned action attempt to track provider-hosted media retrieval.
      # @param event_id [String] ID of the camera event whose image you want to retrieve.
      # @return [Seam::Resources::ActionAttempt] OK
      def get_image(event_id:, wait_for_action_attempt: nil)
        res = @client.post("/cameras/get_image", {event_id: event_id}.compact)

        wait_for_action_attempt = wait_for_action_attempt.nil? ? @defaults.wait_for_action_attempt : wait_for_action_attempt

        Seam::ActionAttemptResolver.resolve(Seam::Resources::ActionAttempt.from_http_response(res, "action_attempt", "/cameras/get_image"), @client, wait_for_action_attempt)
      end
    end
  end
end
