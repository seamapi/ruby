# frozen_string_literal: true

module Seam
  module Clients
    class PoolsSchedules
      def initialize(client:, defaults:)
        @client = client
        @defaults = defaults
      end

      # Creates a pool schedule, which heats specified pool or spa water to a set point from `starts_at` until `ends_at`. When the schedule ends, Seam turns the heating off unless another schedule is active. When schedules on the same water overlap, Seam heats to the highest set point among them. The set point must be within the range reported by the device's `properties.min_heating_set_point_*` and `properties.max_heating_set_point_*` fields.
      # @param device_id [String] ID of the device for the pool or spa water that the schedule heats.
      # @param ends_at [String] Date and time at which Seam stops heating for this schedule, in [ISO 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format.
      # @param starts_at [String] Date and time at which Seam starts heating the water, in [ISO 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format. Heating can take hours, so set this early enough for the water to reach the set point.
      # @param temperature_setting [Hash] Temperature setting that Seam applies during the schedule.
      # @param name [String, nil] Name of the pool schedule.
      # @param pool_schedule_key [String, nil] Your key for the pool schedule, for example the ID of the reservation it heats the pool for. Use it to find the schedule with `/pools/schedules/list`.
      # @return [Seam::Resources::PoolSchedule] OK
      def create(device_id:, ends_at:, starts_at:, temperature_setting:, name: nil, pool_schedule_key: nil)
        res = @client.post("/pools/schedules/create", {device_id: device_id, ends_at: ends_at, starts_at: starts_at, temperature_setting: temperature_setting, name: name, pool_schedule_key: pool_schedule_key}.compact)

        Seam::Resources::PoolSchedule.from_http_response(res, "pool_schedule", "/pools/schedules/create")
      end

      # Deletes a specified pool schedule. If the schedule is active, Seam turns the heating off right away unless another schedule is active. A client session for a customer can delete only the pool schedules that it created. A pool schedule that a reservation automation created follows its reservation and cannot be deleted.
      # @param pool_schedule_id [String] ID of the pool schedule that you want to delete.
      # @return [nil] OK
      def delete(pool_schedule_id:)
        @client.delete("/pools/schedules/delete", {pool_schedule_id: pool_schedule_id}.compact)

        nil
      end

      # Returns a specified pool schedule.
      # @param pool_schedule_id [String] ID of the pool schedule that you want to get.
      # @return [Seam::Resources::PoolSchedule] OK
      def get(pool_schedule_id:)
        res = @client.get("/pools/schedules/get", {pool_schedule_id: pool_schedule_id}.compact)

        Seam::Resources::PoolSchedule.from_http_response(res, "pool_schedule", "/pools/schedules/get")
      end

      # Returns a list of pool schedules, newest first.
      # @param device_ids [Array<String>, nil] IDs of the pool or spa devices for which you want to list schedules.
      # @param limit [Integer, nil] Maximum number of records to return per page.
      # @param page_cursor [String, Seam::Null, nil] Identifies the specific page of results to return, obtained from the previous page's `next_page_cursor`.
      # @param pool_schedule_key [String, nil] Key of the pool schedules that you want to list.
      # @return [Seam::Resources::PoolSchedule] OK
      def list(device_ids: nil, limit: nil, page_cursor: nil, pool_schedule_key: nil)
        res = @client.get("/pools/schedules/list", {device_ids: device_ids, limit: limit, page_cursor: page_cursor, pool_schedule_key: pool_schedule_key}.compact)

        Seam::Resources::PoolSchedule.list_from_http_response(res, "pool_schedules", "/pools/schedules/list")
      end

      # Updates a specified pool schedule. Seam applies the change to the pool or spa right away if it affects the heating now. A client session for a customer can update only the pool schedules that it created. A pool schedule that a reservation automation created follows its reservation and cannot be updated.
      # @param pool_schedule_id [String] ID of the pool schedule that you want to update.
      # @param ends_at [String, nil] Date and time at which Seam stops heating for this schedule, in [ISO 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format.
      # @param name [String, nil] Name of the pool schedule.
      # @param pool_schedule_key [String, nil] Your key for the pool schedule.
      # @param starts_at [String, nil] Date and time at which Seam starts heating the water, in [ISO 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format.
      # @param temperature_setting [Hash, nil] Temperature setting that Seam applies during the schedule.
      # @return [nil] OK
      def update(pool_schedule_id:, ends_at: nil, name: nil, pool_schedule_key: nil, starts_at: nil, temperature_setting: nil)
        @client.patch("/pools/schedules/update", {pool_schedule_id: pool_schedule_id, ends_at: ends_at, name: name, pool_schedule_key: pool_schedule_key, starts_at: starts_at, temperature_setting: temperature_setting}.compact)

        nil
      end
    end
  end
end
