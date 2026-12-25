# frozen_string_literal: true

require "seam/action_attempt_resolver"

module Seam
  module Clients
    class Pools
      def initialize(client:, defaults:)
        @client = client
        @defaults = defaults
      end

      def schedules
        @schedules ||= Seam::Clients::PoolsSchedules.new(client: @client, defaults: @defaults)
      end

      # Requests heating of specified pool or spa water to a set point. The set point must be within the range reported by the device's `properties.min_heating_set_point_*` and `properties.max_heating_set_point_*` fields. The returned action attempt stays `pending` until the pool controller reports the requested state back, and fails with `temperature_setting_not_confirmed` if it never does. To check whether the water supports temperature control, use `device.can_control_temperature`. While heating is on and the water is not circulating, the device carries a `water_not_circulating` warning, because the heater cannot heat water that is not flowing through it.
      # @param device_id [String] ID of the device for the pool or spa water that you want to heat.
      # @param heating_set_point_celsius [Float, nil] Target water temperature in °C. Provide exactly one of `heating_set_point_celsius` and `heating_set_point_fahrenheit`.
      # @param heating_set_point_fahrenheit [Float, nil] Target water temperature in °F. Provide exactly one of `heating_set_point_celsius` and `heating_set_point_fahrenheit`.
      # @param will_start_circulation [Boolean, nil] Indicates whether Seam starts water circulation if the water is not circulating when heating is requested. A heater only heats water that is flowing through it. Seam asks the pool controller to stop the circulation that it started once the water reaches the set point, heating is turned off, or 72 hours pass, and never stops circulation that it did not start. If the controller is offline, Seam sends the stop when it reconnects. Seam starts circulation only when it handles this request; if circulation stops later, Seam does not start it again. Not every pool or spa supports this: the request fails with `start_circulation_not_supported` if Seam cannot start circulation for the water.
      # @return [Seam::Resources::ActionAttempt] OK
      def heat(device_id:, heating_set_point_celsius: nil, heating_set_point_fahrenheit: nil, will_start_circulation: nil, wait_for_action_attempt: nil)
        res = @client.post("/pools/heat", {device_id: device_id, heating_set_point_celsius: heating_set_point_celsius, heating_set_point_fahrenheit: heating_set_point_fahrenheit, will_start_circulation: will_start_circulation}.compact)

        wait_for_action_attempt = wait_for_action_attempt.nil? ? @defaults.wait_for_action_attempt : wait_for_action_attempt

        Seam::ActionAttemptResolver.resolve(Seam::Resources::ActionAttempt.from_http_response(res, "action_attempt", "/pools/heat"), @client, wait_for_action_attempt)
      end

      # Returns a list of all pool controllers, pools, and spas. Each controller lists its pools and spas in `child_device_ids`, and each pool or spa carries its controller in `parent_device_id`.
      # @param connect_webview_id [String, nil] ID of the Connect Webview for which you want to list devices.
      # @param connected_account_id [String, nil] ID of the connected account for which you want to list devices.
      # @param customer_key [String, nil] Customer key for which you want to list devices.
      # @param device_type [String, nil] Device type by which you want to filter pool devices.
      # @param device_types [Array<String>, nil] Array of device types by which you want to filter pool devices.
      # @return [Seam::Resources::Device] OK
      def list(connect_webview_id: nil, connected_account_id: nil, customer_key: nil, device_type: nil, device_types: nil)
        res = @client.get("/pools/list", {connect_webview_id: connect_webview_id, connected_account_id: connected_account_id, customer_key: customer_key, device_type: device_type, device_types: device_types}.compact)

        Seam::Resources::Device.list_from_http_response(res, "devices", "/pools/list")
      end

      # Turns off equipment that Seam controls for specified pool or spa water. To turn off only the temperature controller, pass `temperature_controller_mode: "off"`. If you omit every equipment option, Seam turns off all equipment that it controls for the water. Seam controls only the temperature controller today, so both requests do the same thing, but a request without options will also turn off any equipment that Seam adds control of later, such as lights. The set point is left unchanged. The returned action attempt stays `pending` until the pool controller reports temperature control as off, and fails with `temperature_setting_not_confirmed` if it never does. To check whether the water supports temperature control, use `device.can_control_temperature`.
      # @param device_id [String] ID of the device for the pool or spa water that you want to turn off.
      # @param temperature_controller_mode [String, nil] Pass `off` to turn off the temperature controller of the water. If you omit every equipment option, Seam turns off all equipment that it controls for the water.
      # @return [Seam::Resources::ActionAttempt] OK
      def turn_off(device_id:, temperature_controller_mode: nil, wait_for_action_attempt: nil)
        res = @client.post("/pools/turn_off", {device_id: device_id, temperature_controller_mode: temperature_controller_mode}.compact)

        wait_for_action_attempt = wait_for_action_attempt.nil? ? @defaults.wait_for_action_attempt : wait_for_action_attempt

        Seam::ActionAttemptResolver.resolve(Seam::Resources::ActionAttempt.from_http_response(res, "action_attempt", "/pools/turn_off"), @client, wait_for_action_attempt)
      end
    end
  end
end
