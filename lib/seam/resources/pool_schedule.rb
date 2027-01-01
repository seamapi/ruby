# frozen_string_literal: true

module Seam
  module Resources
    # Represents a pool schedule, which heats pool or spa water to a set point between a start and an end time. When schedules on the same water overlap, Seam heats to the highest set point among them. Pool heating needs circulating water, and Seam never starts pumps or moves valves.
    class PoolSchedule < BaseResource
      # Known `error_code` values load as subclasses; unknown values remain Errors instances for forward compatibility.
      class Errors < BaseResource
        # Indicates that the pool schedule's set point is outside the range the pool or spa now accepts, so Seam will not heat to it. Update the schedule to a set point within the device's `properties.min_heating_set_point_*` and `properties.max_heating_set_point_*` range. If a reservation automation created the schedule, change the set point in the automation instead.
        class HeatingSetPointOutOfRange < Errors
          # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `heating_set_point_out_of_range`
          attr_accessor :error_code
          # Detailed description of the issue. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Date and time at which Seam created the issue.
          # @return [Time]
          date_accessor :created_at
        end

        # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
        # @return [String]
        # Known values:
        # - `heating_set_point_out_of_range`
        attr_accessor :error_code
        # Detailed description of the issue. Provides insights into the issue and potentially how to rectify it.
        # @return [String]
        attr_accessor :message
        # Date and time at which Seam created the issue.
        # @return [Time]
        date_accessor :created_at

        discriminated_by :error_code, {
          "heating_set_point_out_of_range" => HeatingSetPointOutOfRange
        }.freeze
      end

      class TemperatureSetting < BaseResource
        # Temperature to which Seam heats the water during the schedule, in °C.
        # @return [Float]
        attr_accessor :heating_set_point_celsius
        # Temperature to which Seam heats the water during the schedule, in °F.
        # @return [Float]
        attr_accessor :heating_set_point_fahrenheit
      end

      # Known `warning_code` values load as subclasses; unknown values remain Warnings instances for forward compatibility.
      class Warnings < BaseResource
        # Indicates that the pool schedule is active but the pool or spa water is not circulating, so the heater cannot heat it. Pool schedules do not start circulation; the water heats once the pool's own pump schedule or someone at the pool starts the pump.
        class WaterNotCirculating < Warnings
          # Detailed description of the issue. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Unique identifier of the type of warning. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `water_not_circulating`
          attr_accessor :warning_code
          # Date and time at which Seam created the issue.
          # @return [Time]
          date_accessor :created_at
        end

        # Indicates that Seam may be unable to change the pool or spa heating when the pool schedule starts or ends. The warning message explains the cause, for example the pool controller being offline or in service mode. Present while the schedule is active or starts within an hour; Seam keeps retrying and the warning clears once the cause does.
        class ScheduleActivationMayFail < Warnings
          # Detailed description of the issue. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Unique identifier of the type of warning. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `schedule_activation_may_fail`
          attr_accessor :warning_code
          # Date and time at which Seam created the issue.
          # @return [Time]
          date_accessor :created_at
        end

        # Detailed description of the issue. Provides insights into the issue and potentially how to rectify it.
        # @return [String]
        attr_accessor :message
        # Unique identifier of the type of warning. Enables quick recognition and categorization of the issue.
        # @return [String]
        # Known values:
        # - `water_not_circulating`
        # - `schedule_activation_may_fail`
        attr_accessor :warning_code
        # Date and time at which Seam created the issue.
        # @return [Time]
        date_accessor :created_at

        discriminated_by :warning_code, {
          "water_not_circulating" => WaterNotCirculating,
          "schedule_activation_may_fail" => ScheduleActivationMayFail
        }.freeze
      end

      # Temperature setting that Seam applies during the schedule.
      # @return [TemperatureSetting]
      resource_accessor :temperature_setting, TemperatureSetting
      # Errors associated with the pool schedule.
      # @return [Array<Errors>]
      resource_list_accessor :errors, Errors
      # Warnings associated with the pool schedule.
      # @return [Array<Warnings>]
      resource_list_accessor :warnings, Warnings
      # ID of the device for the pool or spa water that the schedule heats.
      # @return [String]
      attr_accessor :device_id
      # User-friendly name to identify the pool schedule.
      # @return [String, nil]
      attr_accessor :name
      # ID of the pool schedule.
      # @return [String]
      attr_accessor :pool_schedule_id
      # Your key for the pool schedule, for example the ID of the reservation it heats the pool for. Pool schedules that reservation automations create use the reservation key.
      # @return [String, nil]
      attr_accessor :pool_schedule_key
      # ID of the workspace that contains the pool schedule.
      # @return [String]
      attr_accessor :workspace_id

      # Date and time at which the pool schedule was created.
      # @return [Time]
      date_accessor :created_at

      # Date and time at which Seam stops heating for this schedule, in [ISO 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format. Unless another schedule is active, Seam turns the heating off.
      # @return [Time]
      date_accessor :ends_at

      # Date and time at which Seam starts heating the pool or spa, in [ISO 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format. Heating can take hours, so set this early enough for the water to reach the set point.
      # @return [Time]
      date_accessor :starts_at
    end
  end
end
