# frozen_string_literal: true

module Seam
  module Resources
    # Means by which an [access control system user](https://www.seam.co/docs/low-level-apis/access-systems/user-management) gains access at an [entrance](https://www.seam.co/docs/low-level-apis/access-systems/retrieving-entrance-details). The `acs_credential` object represents a [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials) that provides an ACS user access within an [access control system](https://www.seam.co/docs/low-level-apis/access-systems).
    #
    # An access control system generally uses digital means of access to authorize a user trying to get through a specific entrance. Examples of credentials include plastic key cards, mobile keys, biometric identifiers, and PIN codes. The electronic nature of these credentials, as well as the fact that access is centralized, enables both the rapid provisioning and rescinding of access and the ability to compile access audit logs.
    #
    # For each `acs_credential`, you define the access method. You can also specify additional properties, such as a PIN code, depending on the credential type.
    #
    # For granting a person access to a space, [Access Grants](https://www.seam.co/docs/use-cases/granting-access) are the default and recommended approach. Use the lower-level ACS credential API directly only when you specifically need to manage individual credentials.
    class AcsCredential < BaseResource
      class AkilesMetadata < BaseResource
        # ID of the Akiles member PIN.
        # @return [String, nil]
        attr_accessor :member_pin_id
      end

      class AssaAbloyVostioMetadata < BaseResource
        # Indicates whether the credential should auto-join. For an auto-join credential, Seam automatically issues an override card if there are no other cards and a joiner card if there are existing cards on the doors.
        # @return [Boolean, nil]
        attr_accessor :auto_join
        # Names of the doors to which to grant access in the Vostio access system.
        # @return [Array<String>]
        attr_accessor :door_names
        # Endpoint ID in the Vostio access system.
        # @return [String, nil]
        attr_accessor :endpoint_id
        # Key ID in the Vostio access system.
        # @return [String, nil]
        attr_accessor :key_id
        # Key issuing request ID in the Vostio access system.
        # @return [String, nil]
        attr_accessor :key_issuing_request_id
        # IDs of the guest entrances to override in the Vostio access system.
        # @return [Array<String>]
        attr_accessor :override_guest_acs_entrance_ids
      end

      class Errors < BaseResource
        # @return [String]
        attr_accessor :error_code
        # @return [String]
        attr_accessor :message
        # Date and time at which Seam created the error.
        # @return [Time]
        date_accessor :created_at
      end

      class VisionlineMetadata < BaseResource
        # Indicates whether the credential should auto-join. For an auto-join credential, Seam automatically issues an override card if there are no other cards and a joiner card if there are existing cards on the doors.
        # @return [Boolean, nil]
        attr_accessor :auto_join
        # Card function type in the Visionline access system.
        # @return [String, nil]
        # Known values:
        # - `guest`
        # - `staff`
        attr_accessor :card_function_type
        # ID of the card in the Visionline access system.
        # @return [String, nil]
        attr_accessor :card_id
        # Common entrance IDs in the Visionline access system.
        # @return [Array<String>]
        attr_accessor :common_acs_entrance_ids
        # ID of the credential in the Visionline access system.
        # @return [String, nil]
        attr_accessor :credential_id
        # Guest entrance IDs in the Visionline access system.
        # @return [Array<String>]
        attr_accessor :guest_acs_entrance_ids
        # Indicates whether the credential is valid.
        # @return [Boolean, nil]
        attr_accessor :is_valid
        # IDs of the credentials to which you want to join.
        # @return [Array<String>]
        attr_accessor :joiner_acs_credential_ids
      end

      # Known `warning_code` values load as subclasses; unknown values remain Warnings instances for forward compatibility.
      class Warnings < BaseResource
        # Indicates that the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials) is waiting to be issued.
        class WaitingToBeIssued < Warnings
          # Detailed description of the warning. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Unique identifier of the type of warning. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `waiting_to_be_issued`
          attr_accessor :warning_code
          # Date and time at which Seam created the warning.
          # @return [Time]
          date_accessor :created_at
        end

        # Indicates that the schedule of one of the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials)'s children was modified externally.
        class ScheduleExternallyModified < Warnings
          # Detailed description of the warning. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Unique identifier of the type of warning. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `schedule_externally_modified`
          attr_accessor :warning_code
          # Date and time at which Seam created the warning.
          # @return [Time]
          date_accessor :created_at
        end

        # Indicates that the schedule of the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials) was modified to avoid creating a credential with a start date in the past.
        class ScheduleModified < Warnings
          # Detailed description of the warning. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Unique identifier of the type of warning. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `schedule_modified`
          attr_accessor :warning_code
          # Date and time at which Seam created the warning.
          # @return [Time]
          date_accessor :created_at
        end

        # Indicates that the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials) is being deleted.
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
          # @return [Time]
          date_accessor :created_at
        end

        # An unknown issue occurred while syncing the state of the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials) with the provider. This issue may affect the proper functioning of the credential.
        class UnknownIssueWithAcsCredential < Warnings
          # Detailed description of the warning. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Unique identifier of the type of warning. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `unknown_issue_with_acs_credential`
          attr_accessor :warning_code
          # Date and time at which Seam created the warning.
          # @return [Time]
          date_accessor :created_at
        end

        # Access permissions for the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials) have changed. [Reissue](https://www.seam.co/docs/low-level-apis/access-systems/working-with-card-encoders-and-scanners/creating-and-encoding-card-based-credentials) (re-encode) the credential. This issue may affect the proper functioning of the credential.
        class NeedsToBeReissued < Warnings
          # Detailed description of the warning. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Unique identifier of the type of warning. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `needs_to_be_reissued`
          attr_accessor :warning_code
          # Date and time at which Seam created the warning.
          # @return [Time]
          date_accessor :created_at
        end

        # Indicates that the requested PIN code could not be used, so the access system assigned a different code. Give the guest the assigned code.
        class RequestedCodeUnavailable < Warnings
          # Detailed description of the warning. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # The PIN code that was assigned instead.
          # @return [String]
          attr_accessor :new_code
          # The originally requested PIN code that could not be used.
          # @return [String]
          attr_accessor :original_code
          # Unique identifier of the type of warning. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `requested_code_unavailable`
          attr_accessor :warning_code
          # Date and time at which Seam created the warning.
          # @return [Time]
          date_accessor :created_at
        end

        # Indicates that the access system can only end card access on fixed time marks, so access was extended past `ends_at` to the next mark. The message states when access actually ends.
        class ScheduleRoundedUp < Warnings
          # Detailed description of the warning. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Unique identifier of the type of warning. Enables quick recognition and categorization of the issue.
          # @return [String]
          # Known values:
          # - `schedule_rounded_up`
          attr_accessor :warning_code
          # Date and time at which Seam created the warning.
          # @return [Time]
          date_accessor :created_at
        end

        # Detailed description of the warning. Provides insights into the issue and potentially how to rectify it.
        # @return [String]
        attr_accessor :message
        # Unique identifier of the type of warning. Enables quick recognition and categorization of the issue.
        # @return [String]
        # Known values:
        # - `waiting_to_be_issued`
        # - `schedule_externally_modified`
        # - `schedule_modified`
        # - `being_deleted`
        # - `unknown_issue_with_acs_credential`
        # - `needs_to_be_reissued`
        # - `requested_code_unavailable`
        # - `schedule_rounded_up`
        attr_accessor :warning_code
        # Date and time at which Seam created the warning.
        # @return [Time]
        date_accessor :created_at

        discriminated_by :warning_code, {
          "waiting_to_be_issued" => WaitingToBeIssued,
          "schedule_externally_modified" => ScheduleExternallyModified,
          "schedule_modified" => ScheduleModified,
          "being_deleted" => BeingDeleted,
          "unknown_issue_with_acs_credential" => UnknownIssueWithAcsCredential,
          "needs_to_be_reissued" => NeedsToBeReissued,
          "requested_code_unavailable" => RequestedCodeUnavailable,
          "schedule_rounded_up" => ScheduleRoundedUp
        }.freeze
      end

      # Akiles-specific metadata for the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials).
      # @return [AkilesMetadata, nil]
      resource_accessor :akiles_metadata, AkilesMetadata
      # Vostio-specific metadata for the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials).
      # @return [AssaAbloyVostioMetadata, nil]
      resource_accessor :assa_abloy_vostio_metadata, AssaAbloyVostioMetadata
      # Visionline-specific metadata for the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials).
      # @return [VisionlineMetadata, nil]
      resource_accessor :visionline_metadata, VisionlineMetadata
      # Errors associated with the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials).
      # @return [Array<Errors>]
      resource_list_accessor :errors, Errors
      # Warnings associated with the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials).
      # @return [Array<Warnings>]
      resource_list_accessor :warnings, Warnings
      # Access method for the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials). Supported values: `code`, `card`, `mobile_key`, `cloud_key`, `qr_code`.
      # @return [String]
      # Known values:
      # - `code`
      # - `card`
      # - `mobile_key`
      # - `cloud_key`
      # - `qr_code`
      attr_accessor :access_method
      # ID of the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials).
      # @return [String]
      attr_accessor :acs_credential_id
      # ID of the credential pool to which the credential belongs.
      # @return [String, nil]
      attr_accessor :acs_credential_pool_id
      # ID of the [access control system](https://www.seam.co/docs/low-level-apis/access-systems) that contains the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials).
      # @return [String]
      attr_accessor :acs_system_id
      # ID of the [ACS user](https://www.seam.co/docs/low-level-apis/access-systems/user-management) to whom the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials) belongs.
      # @return [String, nil]
      attr_accessor :acs_user_id
      # Number of the card associated with the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials).
      # @return [String, nil]
      attr_accessor :card_number
      # Access (PIN) code for the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials).
      # @return [String, nil]
      attr_accessor :code
      # ID of the [connected account](https://www.seam.co/docs/core-concepts/connected-accounts) to which the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials) belongs.
      # @return [String]
      attr_accessor :connected_account_id
      # Display name that corresponds to the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials) type.
      # @return [String]
      attr_accessor :display_name
      # Date and time at which the access system stops honoring the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials), in [ISO 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format. Omitted when the access system enforces no end time on the credential itself. For a credential that belongs to an access grant, the access grant's `starts_at` and `ends_at` decide when access starts and ends.
      # @return [String, nil]
      attr_accessor :ends_at
      # Brand-specific terminology for the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials) type. Supported values: `pti_card`, `brivo_credential`, `hid_credential`, `visionline_card`.
      # @return [String, nil]
      # Known values:
      # - `pti_card`
      # - `brivo_credential`
      # - `hid_credential`
      # - `visionline_card`
      # - `salto_ks_credential`
      # - `assa_abloy_vostio_key`
      # - `salto_space_key`
      # - `latch_access`
      # - `dormakaba_ambiance_credential`
      # - `hotek_card`
      # - `salto_ks_tag`
      # - `avigilon_alta_credential`
      # - `kisi_credential`
      # - `akiles_credential`
      attr_accessor :external_type
      # Display name that corresponds to the brand-specific terminology for the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials) type.
      # @return [String, nil]
      attr_accessor :external_type_display_name
      # Indicates whether the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials) has been encoded onto a card.
      # @return [Boolean, nil]
      attr_accessor :is_issued
      # Indicates whether the latest state of the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials) has been synced from Seam to the provider.
      # @return [Boolean, nil]
      attr_accessor :is_latest_desired_state_synced_with_provider
      # Indicates whether Seam manages the credential.
      # @return [TrueClass]
      attr_accessor :is_managed
      # Indicates whether the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials) is a [multi-phone sync credential](https://www.seam.co/docs/capability-guides/mobile-access/issuing-mobile-credentials-from-an-access-control-system#what-are-multi-phone-sync-credentials).
      # @return [Boolean, nil]
      attr_accessor :is_multi_phone_sync_credential
      # Indicates whether the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials) can only be used once. If `true`, the code becomes invalid after the first use.
      # @return [Boolean, nil]
      attr_accessor :is_one_time_use
      # ID of the parent [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials).
      # @return [String, nil]
      attr_accessor :parent_acs_credential_id
      # Date and time at which the access system starts honoring the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials), in [ISO 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format. Omitted when the access system enforces no start time on the credential itself. For a credential that belongs to an access grant, the access grant's `starts_at` and `ends_at` decide when access starts and ends.
      # @return [String, nil]
      attr_accessor :starts_at
      # ID of the [user identity](https://www.seam.co/docs/api/user_identities/object) to whom the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials) belongs.
      # @return [String, nil]
      attr_accessor :user_identity_id
      # ID of the workspace that contains the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials).
      # @return [String]
      attr_accessor :workspace_id

      # Date and time at which the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials) was created.
      # @return [Time]
      date_accessor :created_at

      # Date and time at which the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials) was encoded onto a card.
      # @return [Time, nil]
      date_accessor :issued_at

      # Date and time at which the state of the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials) was most recently synced from Seam to the provider.
      # @return [Time, nil]
      date_accessor :latest_desired_state_synced_with_provider_at
    end
  end
end
