# frozen_string_literal: true

module Seam
  module Resources
    # Represents an [unmanaged smart lock access code](https://www.seam.co/docs/low-level-apis/smart-locks/access-codes/migrating-existing-access-codes).
    #
    # An access code is a code used for a keypad or pinpad device. Unlike physical keys, which can easily be lost or duplicated, PIN codes can be customized, tracked, and altered on the fly.
    #
    # When you create an access code on a device in Seam, it is created as a managed access code. Access codes that exist on a device that were not created through Seam are considered unmanaged codes. We strictly limit the operations that can be performed on unmanaged codes.
    #
    # Prior to using Seam to manage your devices, you may have used another lock management system to manage the access codes on your devices. Where possible, we help you keep any existing access codes on devices and transition those codes to ones managed by your Seam workspace.
    #
    # Not all providers support unmanaged access codes. The following providers do not support unmanaged access codes:
    #
    # - [Kwikset](https://www.seam.co/docs/device-and-system-integration-guides/kwikset-locks)
    class UnmanagedAccessCode < BaseResource
      class DormakabaOracodeMetadata < BaseResource
        # Indicates whether the stay can be cancelled via the Dormakaba Oracode API.
        # @return [Boolean, nil]
        attr_accessor :is_cancellable
        # Indicates whether early check-in is available for this stay.
        # @return [Boolean, nil]
        attr_accessor :is_early_checkin_able
        # Indicates whether the stay can be extended via the Dormakaba Oracode API.
        # @return [Boolean, nil]
        attr_accessor :is_extendable
        # Indicates whether the access code can be overridden. When false, the maximum number of overrides has been reached.
        # @return [Boolean, nil]
        attr_accessor :is_overridable
        # Dormakaba Oracode site name associated with this access code.
        # @return [String, nil]
        attr_accessor :site_name
        # Dormakaba Oracode stay ID associated with this access code.
        # @return [Float, nil]
        attr_accessor :stay_id
        # Dormakaba Oracode user level ID associated with this access code.
        # @return [String, nil]
        attr_accessor :user_level_id
        # Dormakaba Oracode user level name associated with this access code.
        # @return [String, nil]
        attr_accessor :user_level_name
      end

      # Known `error_code` values load as subclasses; unknown values remain Errors instances for forward compatibility.
      class Errors < BaseResource
        # Indicates an issue with the device provider that prevents Seam from setting or managing the access code. Seam sets this error only when it knows the cause. The error message describes the cause and what to do.
        class ProviderIssue < Errors
          # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `provider_issue`
          attr_accessor :error_code
          # Indicates that this is an access code error.
          # @return [TrueClass]
          attr_accessor :is_access_code_error
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Date and time at which Seam created the error.
          # @return [Time, nil]
          date_accessor :created_at
        end

        # Failed to set code on device.
        class FailedToSetOnDevice < Errors
          # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `failed_to_set_on_device`
          attr_accessor :error_code
          # Indicates that this is an access code error.
          # @return [TrueClass]
          attr_accessor :is_access_code_error
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Date and time at which Seam created the error.
          # @return [Time, nil]
          date_accessor :created_at
        end

        # Failed to remove code from device.
        class FailedToRemoveFromDevice < Errors
          # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `failed_to_remove_from_device`
          attr_accessor :error_code
          # Indicates that this is an access code error.
          # @return [TrueClass]
          attr_accessor :is_access_code_error
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Date and time at which Seam created the error.
          # @return [Time, nil]
          date_accessor :created_at
        end

        # Duplicate access code detected on device.
        class DuplicateCodeOnDevice < Errors
          # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `duplicate_code_on_device`
          attr_accessor :error_code
          # Indicates that this is an access code error.
          # @return [TrueClass]
          attr_accessor :is_access_code_error
          # ID of the managed access code that conflicts with this managed access code, when Seam can identify it.
          # @return [String, nil]
          attr_accessor :managed_access_code_id
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # ID of the unmanaged access code that conflicts with this managed access code, when Seam can identify it.
          # @return [String, nil]
          attr_accessor :unmanaged_access_code_id
          # Date and time at which Seam created the error.
          # @return [Time, nil]
          date_accessor :created_at
        end

        # No space for access code on device.
        class NoSpaceForAccessCodeOnDevice < Errors
          # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `no_space_for_access_code_on_device`
          attr_accessor :error_code
          # Indicates that this is an access code error.
          # @return [TrueClass]
          attr_accessor :is_access_code_error
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Date and time at which Seam created the error.
          # @return [Time, nil]
          date_accessor :created_at
        end

        # Code was modified or removed externally after Seam successfully set it on the device. The external change conflicts with the state that Seam is trying to apply, so Seam will attempt to set the code on the device again.
        class ConflictingExternalModifications < Errors
          class ModifiedFields < BaseResource
            # The name of the field that was changed (e.g. `code`, `starts_at`, `ends_at`).
            # @return [String]
            attr_accessor :field
            # The previous value of the field.
            # @return [String, nil]
            attr_accessor :from
            # The new value of the field.
            # @return [String, nil]
            attr_accessor :to
          end

          # List of fields that were changed externally, with their previous and new values.
          # @return [Array<ModifiedFields>]
          resource_list_accessor :modified_fields, ModifiedFields
          # Indicates the type of external modification. `modified` means the code's PIN or schedule was changed. `removed` means the code was deleted from the device. `deactivated` means the code is still on the device but was disabled or suspended.
          # @return [String, nil]
          # Known values:
          # - `modified`
          # - `removed`
          # - `deactivated`
          attr_accessor :change_type
          # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `conflicting_external_modifications`
          attr_accessor :error_code
          # Indicates that this is an access code error.
          # @return [TrueClass]
          attr_accessor :is_access_code_error
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Date and time at which Seam created the error.
          # @return [Time, nil]
          date_accessor :created_at
        end

        # Indicates that the access code is disabled or inactive on the device. The code exists but will not grant access until re-enabled.
        class AccessCodeInactive < Errors
          # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `access_code_inactive`
          attr_accessor :error_code
          # Indicates that this is an access code error.
          # @return [TrueClass]
          attr_accessor :is_access_code_error
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Date and time at which Seam created the error.
          # @return [Time, nil]
          date_accessor :created_at
        end

        # The code cannot be set on the device because it violates the device's code constraints (for example, its length, digits, or a too-simple value). The code will not be retried until you change it. See the device's `code_constraints` and `supported_code_lengths`.
        class CodeConstraintsViolated < Errors
          # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `code_constraints_violated`
          attr_accessor :error_code
          # Indicates that this is an access code error.
          # @return [TrueClass]
          attr_accessor :is_access_code_error
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Date and time at which Seam created the error.
          # @return [Time, nil]
          date_accessor :created_at
        end

        # Seam was unable to issue this access code before its start time, so the recipient may be unable to unlock the device. This usually points to a problem that needs attention, such as an offline or disconnected device. This error clears automatically if the access code is eventually issued.
        class FailedToIssue < Errors
          # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `failed_to_issue`
          attr_accessor :error_code
          # Indicates that this is an access code error.
          # @return [TrueClass]
          attr_accessor :is_access_code_error
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Date and time at which Seam created the error.
          # @return [Time, nil]
          date_accessor :created_at
        end

        # Seam was unable to apply this access code's requested update to the device, so the code on the device does not match its requested state. Seam keeps retrying, and this error clears automatically once the update is applied.
        class FailedToUpdate < Errors
          # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `failed_to_update`
          attr_accessor :error_code
          # Indicates that this is an access code error.
          # @return [TrueClass]
          attr_accessor :is_access_code_error
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Date and time at which Seam created the error.
          # @return [Time, nil]
          date_accessor :created_at
        end

        # Seam was unable to remove this access code from the device in time after it was deleted or its `ends_at` passed, so the recipient may still be able to unlock the device. Seam keeps trying to delete it, and this error clears automatically once the access code is no longer usable on the device.
        class FailedToDelete < Errors
          # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `failed_to_delete`
          attr_accessor :error_code
          # Indicates that this is an access code error.
          # @return [TrueClass]
          attr_accessor :is_access_code_error
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Date and time at which Seam created the error.
          # @return [Time, nil]
          date_accessor :created_at
        end

        # Seam was unable to revert changes made outside Seam to this access code, which does not allow external modifications, so the code on the device does not match its requested state. Seam keeps retrying, and this error clears automatically once the device matches.
        class FailedToRevertExternalModifications < Errors
          # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `failed_to_revert_external_modifications`
          attr_accessor :error_code
          # Indicates that this is an access code error.
          # @return [TrueClass]
          attr_accessor :is_access_code_error
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Date and time at which Seam created the error.
          # @return [Time, nil]
          date_accessor :created_at
        end

        # Indicates that the account is disconnected.
        class AccountDisconnected < Errors
          # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `account_disconnected`
          attr_accessor :error_code
          # Indicates that the error is a [connected account](https://www.seam.co/docs/api/connected_accounts/object) error.
          # @return [TrueClass]
          attr_accessor :is_connected_account_error
          # Indicates that the error is not a device error.
          # @return [FalseClass]
          attr_accessor :is_device_error
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Date and time at which Seam created the error.
          # @return [Time]
          date_accessor :created_at
        end

        # Indicates that the Salto site user limit has been reached.
        class SaltoKsSubscriptionLimitExceeded < Errors
          # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `salto_ks_subscription_limit_exceeded`
          attr_accessor :error_code
          # Indicates that the error is a [connected account](https://www.seam.co/docs/api/connected_accounts/object) error.
          # @return [TrueClass]
          attr_accessor :is_connected_account_error
          # Indicates that the error is not a device error.
          # @return [FalseClass]
          attr_accessor :is_device_error
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Date and time at which Seam created the error.
          # @return [Time]
          date_accessor :created_at
        end

        # Indicates that the provider's system to which this device belongs is not letting Seam act on it, so Seam cannot manage access codes or unlock the device. The error message says which of three causes applies. Seam's integration user may not have sufficient permissions on the provider's system, or may have been suspended there: grant the integration user the required permissions in the provider's system, or reauthorize the connected account in Seam. The provider account or site may not have a valid subscription with the provider: set up or renew that subscription with the provider. Or the provider may have rejected the credential Seam uses to operate the device's hub: contact Seam support to re-activate it.
        class InsufficientPermissions < Errors
          # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `insufficient_permissions`
          attr_accessor :error_code
          # Indicates that the error is a [connected account](https://www.seam.co/docs/api/connected_accounts/object) error.
          # @return [TrueClass]
          attr_accessor :is_connected_account_error
          # Indicates that the error is not a device error.
          # @return [FalseClass]
          attr_accessor :is_device_error
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Date and time at which Seam created the error.
          # @return [Time]
          date_accessor :created_at
        end

        # Indicates that one or more dormakaba sites associated with the connected account could not be connected. Contact dormakaba support.
        class DormakabaSitesDisconnected < Errors
          # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `dormakaba_sites_disconnected`
          attr_accessor :error_code
          # Indicates that the error is a [connected account](https://www.seam.co/docs/api/connected_accounts/object) error.
          # @return [TrueClass]
          attr_accessor :is_connected_account_error
          # Indicates that the error is not a device error.
          # @return [FalseClass]
          attr_accessor :is_device_error
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Date and time at which Seam created the error.
          # @return [Time]
          date_accessor :created_at
        end

        # Indicates that the device is offline.
        class DeviceOffline < Errors
          # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `device_offline`
          attr_accessor :error_code
          # Indicates that the error is a device error.
          # @return [TrueClass]
          attr_accessor :is_device_error
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Date and time at which Seam created the error.
          # @return [Time]
          date_accessor :created_at
        end

        # Indicates that the device has been removed.
        class DeviceRemoved < Errors
          # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `device_removed`
          attr_accessor :error_code
          # Indicates that the error is a device error.
          # @return [TrueClass]
          attr_accessor :is_device_error
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Date and time at which Seam created the error.
          # @return [Time]
          date_accessor :created_at
        end

        # Indicates that the hub is disconnected.
        class HubDisconnected < Errors
          # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `hub_disconnected`
          attr_accessor :error_code
          # Indicates that the error is a device error.
          # @return [TrueClass]
          attr_accessor :is_device_error
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Date and time at which Seam created the error.
          # @return [Time]
          date_accessor :created_at
        end

        # Indicates that the device is disconnected.
        class DeviceDisconnected < Errors
          # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `device_disconnected`
          attr_accessor :error_code
          # Indicates that the error is a device error.
          # @return [TrueClass]
          attr_accessor :is_device_error
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Date and time at which Seam created the error.
          # @return [Time]
          date_accessor :created_at
        end

        # Indicates that the [backup access code pool](https://www.seam.co/docs/low-level-apis/smart-locks/access-codes/backup-access-codes) is empty.
        class EmptyBackupAccessCodePool < Errors
          # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `empty_backup_access_code_pool`
          attr_accessor :error_code
          # Indicates that the error is a device error.
          # @return [TrueClass]
          attr_accessor :is_device_error
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Date and time at which Seam created the error.
          # @return [Time]
          date_accessor :created_at
        end

        # Indicates that the user is not authorized to use the August lock.
        class AugustLockNotAuthorized < Errors
          # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `august_lock_not_authorized`
          attr_accessor :error_code
          # Indicates that the error is a device error.
          # @return [TrueClass]
          attr_accessor :is_device_error
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Date and time at which Seam created the error.
          # @return [Time]
          date_accessor :created_at
        end

        # Indicates that the lock has about one week, two days, or a critically low amount of battery life remaining. Replace the lock's batteries promptly to avoid losing access.
        class LowBattery < Errors
          # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `low_battery`
          attr_accessor :error_code
          # Indicates that the error is a device error.
          # @return [TrueClass]
          attr_accessor :is_device_error
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Date and time at which Seam created the error.
          # @return [Time]
          date_accessor :created_at
        end

        # Indicates that device credentials are missing.
        class MissingDeviceCredentials < Errors
          # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `missing_device_credentials`
          attr_accessor :error_code
          # Indicates that the error is a device error.
          # @return [TrueClass]
          attr_accessor :is_device_error
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Date and time at which Seam created the error.
          # @return [Time]
          date_accessor :created_at
        end

        # Indicates that the auxiliary heat is running.
        class AuxiliaryHeatRunning < Errors
          # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `auxiliary_heat_running`
          attr_accessor :error_code
          # Indicates that the error is a device error.
          # @return [TrueClass]
          attr_accessor :is_device_error
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Date and time at which Seam created the error.
          # @return [Time]
          date_accessor :created_at
        end

        # Indicates that a subscription is required to connect.
        class SubscriptionRequired < Errors
          # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `subscription_required`
          attr_accessor :error_code
          # Indicates that the error is a device error.
          # @return [TrueClass]
          attr_accessor :is_device_error
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Date and time at which Seam created the error.
          # @return [Time]
          date_accessor :created_at
        end

        # Indicates that the Seam API cannot communicate with [Seam Bridge](https://www.seam.co/docs/capability-guides/seam-bridge), for example, if the Seam Bridge executable has stopped or if the computer running the Seam Bridge executable is offline. See also [Troubleshooting Your Access Control System](https://www.seam.co/docs/low-level-apis/access-systems/troubleshooting-your-access-control-system#acs_system-errors-seam_bridge_disconnected).
        class BridgeDisconnected < Errors
          # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `bridge_disconnected`
          attr_accessor :error_code
          # Indicates whether the error is related to [Seam Bridge](https://www.seam.co/docs/capability-guides/seam-bridge).
          # @return [Boolean, nil]
          attr_accessor :is_bridge_error
          # Indicates whether the error is related specifically to the connected account.
          # @return [Boolean, nil]
          attr_accessor :is_connected_account_error
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Date and time at which Seam created the error.
          # @return [Time]
          date_accessor :created_at
        end

        # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
        # @return [String]
        # Known values:
        # - `provider_issue`
        # - `failed_to_set_on_device`
        # - `failed_to_remove_from_device`
        # - `duplicate_code_on_device`
        # - `no_space_for_access_code_on_device`
        # - `conflicting_external_modifications`
        # - `access_code_inactive`
        # - `code_constraints_violated`
        # - `failed_to_issue`
        # - `failed_to_update`
        # - `failed_to_delete`
        # - `failed_to_revert_external_modifications`
        # - `account_disconnected`
        # - `salto_ks_subscription_limit_exceeded`
        # - `insufficient_permissions`
        # - `dormakaba_sites_disconnected`
        # - `device_offline`
        # - `device_removed`
        # - `hub_disconnected`
        # - `device_disconnected`
        # - `empty_backup_access_code_pool`
        # - `august_lock_not_authorized`
        # - `low_battery`
        # - `missing_device_credentials`
        # - `auxiliary_heat_running`
        # - `subscription_required`
        # - `bridge_disconnected`
        attr_accessor :error_code
        # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
        # @return [String]
        attr_accessor :message
        # Date and time at which Seam created the error.
        # @return [Time, nil]
        date_accessor :created_at

        discriminated_by :error_code, {
          "provider_issue" => ProviderIssue,
          "failed_to_set_on_device" => FailedToSetOnDevice,
          "failed_to_remove_from_device" => FailedToRemoveFromDevice,
          "duplicate_code_on_device" => DuplicateCodeOnDevice,
          "no_space_for_access_code_on_device" => NoSpaceForAccessCodeOnDevice,
          "conflicting_external_modifications" => ConflictingExternalModifications,
          "access_code_inactive" => AccessCodeInactive,
          "code_constraints_violated" => CodeConstraintsViolated,
          "failed_to_issue" => FailedToIssue,
          "failed_to_update" => FailedToUpdate,
          "failed_to_delete" => FailedToDelete,
          "failed_to_revert_external_modifications" => FailedToRevertExternalModifications,
          "account_disconnected" => AccountDisconnected,
          "salto_ks_subscription_limit_exceeded" => SaltoKsSubscriptionLimitExceeded,
          "insufficient_permissions" => InsufficientPermissions,
          "dormakaba_sites_disconnected" => DormakabaSitesDisconnected,
          "device_offline" => DeviceOffline,
          "device_removed" => DeviceRemoved,
          "hub_disconnected" => HubDisconnected,
          "device_disconnected" => DeviceDisconnected,
          "empty_backup_access_code_pool" => EmptyBackupAccessCodePool,
          "august_lock_not_authorized" => AugustLockNotAuthorized,
          "low_battery" => LowBattery,
          "missing_device_credentials" => MissingDeviceCredentials,
          "auxiliary_heat_running" => AuxiliaryHeatRunning,
          "subscription_required" => SubscriptionRequired,
          "bridge_disconnected" => BridgeDisconnected
        }.freeze
      end

      # Known `warning_code` values load as subclasses; unknown values remain Warnings instances for forward compatibility.
      class Warnings < BaseResource
        # The access code's PIN rotates periodically when the code is renewed. Retrieve the latest code before each use.
        class CodeRotatesPeriodically < Warnings
          # Detailed description of the warning. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Unique identifier of the type of warning. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `code_rotates_periodically`
          attr_accessor :warning_code
          # Date and time at which Seam created the warning.
          # @return [Time, nil]
          date_accessor :created_at
        end

        # The device's time zone is unknown and this code's time frame crosses a daylight-saving transition in at least one plausible time zone. A 1-hour safety buffer has been applied to the side of the time frame affected by the transition (`ends_at` for spring-forward, `starts_at` for fall-back) so the code stays active through the shift — the code may be usable up to 1 hour beyond your requested window. Set the device's time zone via `/devices/report_provider_metadata` to clear the buffer and guarantee exact handling.
        class TimeFrameAdjustedForUnknownTimeZone < Warnings
          # Detailed description of the warning. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Unique identifier of the type of warning. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `time_frame_adjusted_for_unknown_time_zone`
          attr_accessor :warning_code
          # Date and time at which Seam created the warning.
          # @return [Time, nil]
          date_accessor :created_at
        end

        # Code was modified or removed externally after Seam successfully set it on the device. External modification is allowed for this code, so the externally modified state is being honored.
        class ExternalModificationInEffect < Warnings
          class ModifiedFields < BaseResource
            # The name of the field that was changed (e.g. `code`, `starts_at`, `ends_at`).
            # @return [String]
            attr_accessor :field
            # The previous value of the field.
            # @return [String, nil]
            attr_accessor :from
            # The new value of the field.
            # @return [String, nil]
            attr_accessor :to
          end

          # List of fields that were changed externally, with their previous and new values.
          # @return [Array<ModifiedFields>]
          resource_list_accessor :modified_fields, ModifiedFields
          # Indicates the type of external modification. `modified` means the code's PIN or schedule was changed. `removed` means the code was deleted from the device. `deactivated` means the code is still on the device but was disabled or suspended.
          # @return [String, nil]
          # Known values:
          # - `modified`
          # - `removed`
          # - `deactivated`
          attr_accessor :change_type
          # Detailed description of the warning. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Unique identifier of the type of warning. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `external_modification_in_effect`
          attr_accessor :warning_code
          # Date and time at which Seam created the warning.
          # @return [Time, nil]
          date_accessor :created_at
        end

        # Delay in setting code on device.
        class DelayInSettingOnDevice < Warnings
          # Detailed description of the warning. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Unique identifier of the type of warning. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `delay_in_setting_on_device`
          attr_accessor :warning_code
          # Date and time at which Seam created the warning.
          # @return [Time, nil]
          date_accessor :created_at
        end

        # Delay in removing code from device.
        class DelayInRemovingFromDevice < Warnings
          # Detailed description of the warning. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Unique identifier of the type of warning. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `delay_in_removing_from_device`
          attr_accessor :warning_code
          # Date and time at which Seam created the warning.
          # @return [Time, nil]
          date_accessor :created_at
        end

        # Seam has not yet issued this access code, even though its start time is approaching, so access may not be ready when the recipient arrives. Seam is still attempting to issue it, and this warning clears automatically once issuance succeeds.
        class DelayInIssuing < Warnings
          # Detailed description of the warning. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Unique identifier of the type of warning. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `delay_in_issuing`
          attr_accessor :warning_code
          # Date and time at which Seam created the warning.
          # @return [Time, nil]
          date_accessor :created_at
        end

        # Third-party integration detected that may cause access codes to fail.
        class ThirdPartyIntegrationDetected < Warnings
          # Detailed description of the warning. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Unique identifier of the type of warning. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `third_party_integration_detected`
          attr_accessor :warning_code
          # Date and time at which Seam created the warning.
          # @return [Time, nil]
          date_accessor :created_at
        end

        # Algopins must be used within 24 hours.
        class IglooAlgopinMustBeUsedWithinN24Hours < Warnings
          # Detailed description of the warning. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Unique identifier of the type of warning. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `igloo_algopin_must_be_used_within_24_hours`
          attr_accessor :warning_code
          # Date and time at which Seam created the warning.
          # @return [Time, nil]
          date_accessor :created_at
        end

        # Management was transferred to another workspace.
        class ManagementTransferred < Warnings
          # Detailed description of the warning. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Unique identifier of the type of warning. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `management_transferred`
          attr_accessor :warning_code
          # Date and time at which Seam created the warning.
          # @return [Time, nil]
          date_accessor :created_at
        end

        # A backup access code has been pulled and is being used in place of this access code.
        class UsingBackupAccessCode < Warnings
          # Detailed description of the warning. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Unique identifier of the type of warning. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `using_backup_access_code`
          attr_accessor :warning_code
          # Date and time at which Seam created the warning.
          # @return [Time, nil]
          date_accessor :created_at
        end

        # Access code is being deleted, because it was deleted or passed its `ends_at`. It can no longer be updated.
        class BeingDeleted < Warnings
          # Detailed description of the warning. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Unique identifier of the type of warning. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `being_deleted`
          attr_accessor :warning_code
          # Date and time at which Seam created the warning.
          # @return [Time, nil]
          date_accessor :created_at
        end

        # Seam had been unable to reach the device for an extended period when this access code was created, so the code is unlikely to be set until the device reconnects. Check the device's connection. This warning clears automatically when the device comes back online or the code is set on the device.
        class DeviceUnreachableForExtendedPeriod < Warnings
          # Detailed description of the warning. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Unique identifier of the type of warning. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `device_unreachable_for_extended_period`
          attr_accessor :warning_code
          # Date and time at which Seam created the warning.
          # @return [Time, nil]
          date_accessor :created_at
          # Date and time since which Seam has been unable to reach the device.
          # @return [Time]
          date_accessor :device_unreachable_since
        end

        # Indicates that the device provider returned an error that Seam does not recognize, so Seam cannot name the cause. Appears only when an operation on the access code is also delayed or has failed.
        class UnknownIssueWithAccessCode < Warnings
          # Detailed description of the warning. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Unique identifier of the type of warning. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `unknown_issue_with_access_code`
          attr_accessor :warning_code
          # Date and time at which Seam created the warning.
          # @return [Time, nil]
          date_accessor :created_at
        end

        # Detailed description of the warning. Provides insights into the issue and potentially how to rectify it.
        # @return [String]
        attr_accessor :message
        # Unique identifier of the type of warning. Enables quick recognition and categorization of the issue.
        # @return [String]
        # Known values:
        # - `code_rotates_periodically`
        # - `time_frame_adjusted_for_unknown_time_zone`
        # - `external_modification_in_effect`
        # - `delay_in_setting_on_device`
        # - `delay_in_removing_from_device`
        # - `delay_in_issuing`
        # - `third_party_integration_detected`
        # - `igloo_algopin_must_be_used_within_24_hours`
        # - `management_transferred`
        # - `using_backup_access_code`
        # - `being_deleted`
        # - `device_unreachable_for_extended_period`
        # - `unknown_issue_with_access_code`
        attr_accessor :warning_code
        # Date and time at which Seam created the warning.
        # @return [Time, nil]
        date_accessor :created_at

        discriminated_by :warning_code, {
          "code_rotates_periodically" => CodeRotatesPeriodically,
          "time_frame_adjusted_for_unknown_time_zone" => TimeFrameAdjustedForUnknownTimeZone,
          "external_modification_in_effect" => ExternalModificationInEffect,
          "delay_in_setting_on_device" => DelayInSettingOnDevice,
          "delay_in_removing_from_device" => DelayInRemovingFromDevice,
          "delay_in_issuing" => DelayInIssuing,
          "third_party_integration_detected" => ThirdPartyIntegrationDetected,
          "igloo_algopin_must_be_used_within_24_hours" => IglooAlgopinMustBeUsedWithinN24Hours,
          "management_transferred" => ManagementTransferred,
          "using_backup_access_code" => UsingBackupAccessCode,
          "being_deleted" => BeingDeleted,
          "device_unreachable_for_extended_period" => DeviceUnreachableForExtendedPeriod,
          "unknown_issue_with_access_code" => UnknownIssueWithAccessCode
        }.freeze
      end

      # Metadata for a dormakaba Oracode unmanaged access code. Only present for unmanaged access codes from dormakaba Oracode devices.
      # @return [DormakabaOracodeMetadata, nil]
      resource_accessor :dormakaba_oracode_metadata, DormakabaOracodeMetadata
      # Errors associated with the [access code](https://www.seam.co/docs/low-level-apis/smart-locks/access-codes).
      # @return [Array<Errors>]
      resource_list_accessor :errors, Errors
      # Warnings associated with the [access code](https://www.seam.co/docs/low-level-apis/smart-locks/access-codes).
      # @return [Array<Warnings>]
      resource_list_accessor :warnings, Warnings
      # Unique identifier for the access code.
      # @return [String]
      attr_accessor :access_code_id
      # Indicates that Seam cannot convert this unmanaged access code to a managed access code. Some providers do not support management of unmanaged access codes through API integrations.
      # @return [TrueClass, nil]
      attr_accessor :cannot_be_managed
      # Indicates that Seam cannot delete this unmanaged access code through the provider. If this access code needs to be deleted, it will only be possible from the manufacturer app.
      # @return [TrueClass, nil]
      attr_accessor :cannot_delete_unmanaged_access_code
      # Code used for access. Typically, a numeric or alphanumeric string.
      # @return [String, nil]
      attr_accessor :code
      # Unique identifier for the device associated with the access code.
      # @return [String]
      attr_accessor :device_id
      # Human-readable label for the code's state: `Active` or `Not active`, based on whether the code is set on the device, or `Deleting` while the code is being removed from the device. For display only. The wording is not stable and is not an enumeration — never compare against or branch on it.
      # @return [String]
      attr_accessor :display_status
      # Indicates that Seam does not manage the access code.
      # @return [FalseClass]
      attr_accessor :is_managed
      # Name of the access code. Enables administrators and users to identify the access code easily, especially when there are numerous access codes. Note that the name provided on Seam is used to identify the code on Seam and is not necessarily the name that will appear in the lock provider's app or on the device. This is because lock providers may have constraints on names, such as length, uniqueness, or characters that can be used. In addition, some lock providers may break down names into components such as `first_name` and `last_name`. To provide a consistent experience, Seam identifies the code on Seam by its name but may modify the name that appears on the lock provider's app or on the device. For example, Seam may add additional characters or truncate the name to meet provider constraints. To help your users identify codes set by Seam, Seam provides the name exactly as it appears on the lock provider's app or on the device as a separate property called `appearance`. This is an object with a `name` property and, optionally, `first_name` and `last_name` properties (for providers that break down a name into components).
      # @return [String, nil]
      attr_accessor :name
      # Current status of the access code within the operational lifecycle. `set` indicates that the code is active and operational. `unset` indicates that the code exists on the provider but is not usable on the device.
      # @return [String, nil]
      # Known values:
      # - `set`
      # - `unset`
      # @deprecated Use `display_status` to show a person the code's state.
      attr_accessor :status
      # Type of the access code. `ongoing` access codes are active continuously until deactivated manually. `time_bound` access codes have a specific duration.
      # @return [String]
      # Known values:
      # - `time_bound`
      # - `ongoing`
      attr_accessor :type
      # Unique identifier for the Seam workspace associated with the access code.
      # @return [String]
      attr_accessor :workspace_id

      # Date and time at which the access code was created.
      # @return [Time]
      date_accessor :created_at

      # Date and time after which the time-bound access code becomes inactive.
      # @return [Time, nil]
      date_accessor :ends_at

      # Date and time at which the time-bound access code becomes active.
      # @return [Time, nil]
      date_accessor :starts_at
    end
  end
end
