# frozen_string_literal: true

module Seam
  module Resources
    # Represents a Seam action attempt. Known action types load as subclasses; unknown action types remain ActionAttempt instances for forward compatibility.
    class ActionAttempt < BaseResource
      class Error < BaseResource
        # @return [String]
        attr_accessor :message
      end

      class Result < BaseResource
      end

      class GetCameraClip < ActionAttempt
        class Error < BaseResource
          # @return [String]
          attr_accessor :message
          # @return [String]
          # Known values:
          # - `uncategorized_error`
          # - `action_attempt_expired`
          # - `clip_not_found`
          # - `clip_expired`
          attr_accessor :type
        end

        class Result < BaseResource
          # MIME type of the clip, when known.
          # @return [String, nil]
          attr_accessor :mime_type
          # Short-lived download URL for the clip.
          # @return [String]
          attr_accessor :url
          # When the download URL expires. Seam-signed URLs expire after about five minutes. Omitted when the expiry is unknown.
          # @return [Time, nil]
          date_accessor :expires_at
        end

        # @return [Error, nil]
        # Only present when `status` is `error`; `nil` otherwise.
        resource_accessor :error, Error
        available_only_for_statuses :error, ["error"]
        # @return [Result, nil]
        # Only present when `status` is `success`; `nil` otherwise.
        resource_accessor :result, Result
        available_only_for_statuses :result, ["success"]
        # ID of the action attempt.
        # @return [String]
        attr_accessor :action_attempt_id
        # @return [String]
        # Known values:
        # - `GET_CAMERA_CLIP`
        attr_accessor :action_type
        # @return [String]
        # Known values:
        # - `success`
        # - `pending`
        # - `error`
        attr_accessor :status
        # Date and time at which the action attempt was created.
        # @return [Time]
        date_accessor :created_at
      end

      class GetCameraImage < ActionAttempt
        class Error < BaseResource
          # @return [String]
          attr_accessor :message
          # @return [String]
          # Known values:
          # - `uncategorized_error`
          # - `action_attempt_expired`
          # - `image_not_found`
          # - `image_expired`
          attr_accessor :type
        end

        class Result < BaseResource
          # MIME type of the image, when known.
          # @return [String, nil]
          attr_accessor :mime_type
          # Short-lived download URL for the image.
          # @return [String]
          attr_accessor :url
          # When the download URL expires. Seam-signed URLs expire after about five minutes. Omitted when the expiry is unknown.
          # @return [Time, nil]
          date_accessor :expires_at
        end

        # @return [Error, nil]
        # Only present when `status` is `error`; `nil` otherwise.
        resource_accessor :error, Error
        available_only_for_statuses :error, ["error"]
        # @return [Result, nil]
        # Only present when `status` is `success`; `nil` otherwise.
        resource_accessor :result, Result
        available_only_for_statuses :result, ["success"]
        # ID of the action attempt.
        # @return [String]
        attr_accessor :action_attempt_id
        # @return [String]
        # Known values:
        # - `GET_CAMERA_IMAGE`
        attr_accessor :action_type
        # @return [String]
        # Known values:
        # - `success`
        # - `pending`
        # - `error`
        attr_accessor :status
        # Date and time at which the action attempt was created.
        # @return [Time]
        date_accessor :created_at
      end

      # Locking a door is pending.
      class LockDoor < ActionAttempt
        class Error < BaseResource
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Type of the error.
          # @return [String]
          attr_accessor :type
        end

        class Result < BaseResource
          # Indicates whether the device confirmed that the lock action occurred.
          # @return [Boolean, nil]
          attr_accessor :was_confirmed_by_device
        end

        # Error associated with the action.
        # @return [Error, nil]
        # Only present when `status` is `error`; `nil` otherwise.
        resource_accessor :error, Error
        available_only_for_statuses :error, ["error"]
        # Result of the action.
        # @return [Result, nil]
        # Only present when `status` is `success`; `nil` otherwise.
        resource_accessor :result, Result
        available_only_for_statuses :result, ["success"]
        # ID of the action attempt.
        # @return [String]
        attr_accessor :action_attempt_id
        # Action attempt to track the status of locking a door.
        # @return [String]
        # Known values:
        # - `LOCK_DOOR`
        attr_accessor :action_type
        # @return [String]
        # Known values:
        # - `success`
        # - `pending`
        # - `error`
        attr_accessor :status
        # Date and time at which the action attempt was created.
        # @return [Time]
        date_accessor :created_at
      end

      # Unlocking a door is pending.
      class UnlockDoor < ActionAttempt
        class Error < BaseResource
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Type of the error.
          # @return [String]
          attr_accessor :type
        end

        class Result < BaseResource
          # Indicates whether the device confirmed that the unlock action occurred.
          # @return [Boolean, nil]
          attr_accessor :was_confirmed_by_device
        end

        # Error associated with the action.
        # @return [Error, nil]
        # Only present when `status` is `error`; `nil` otherwise.
        resource_accessor :error, Error
        available_only_for_statuses :error, ["error"]
        # Result of the action.
        # @return [Result, nil]
        # Only present when `status` is `success`; `nil` otherwise.
        resource_accessor :result, Result
        available_only_for_statuses :result, ["success"]
        # ID of the action attempt.
        # @return [String]
        attr_accessor :action_attempt_id
        # Action attempt to track the status of unlocking a door.
        # @return [String]
        # Known values:
        # - `UNLOCK_DOOR`
        attr_accessor :action_type
        # @return [String]
        # Known values:
        # - `success`
        # - `pending`
        # - `error`
        attr_accessor :status
        # Date and time at which the action attempt was created.
        # @return [Time]
        date_accessor :created_at
      end

      # Reading credential data from the physical encoder is pending.
      class ScanCredential < ActionAttempt
        class Error < BaseResource
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Error type to indicate that the Seam Bridge is disconnected or cannot reach the access control system.
          # @return [String]
          # Known values:
          # - `uncategorized_error`
          # - `action_attempt_expired`
          # - `no_credential_on_encoder`
          # - `encoder_not_online`
          # - `encoder_communication_timeout`
          # - `bridge_disconnected`
          attr_accessor :type
        end

        class Result < BaseResource
          class AcsCredentialOnEncoder < BaseResource
            class VisionlineMetadata < BaseResource
              # Indicates whether the card associated with the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials) is cancelled.
              # @return [Boolean, nil]
              attr_accessor :cancelled
              # Format of the card associated with the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials).
              # @return [String, nil]
              # Known values:
              # - `TLCode`
              # - `rfid48`
              attr_accessor :card_format
              # Holder of the card associated with the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials).
              # @return [String, nil]
              attr_accessor :card_holder
              # Card ID for the Visionline card associated with the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials).
              # @return [String, nil]
              attr_accessor :card_id
              # IDs of the common [entrances](https://www.seam.co/docs/low-level-apis/access-systems/retrieving-entrance-details) for the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials).
              # @return [Array<String>]
              attr_accessor :common_acs_entrance_ids
              # Indicates whether the card associated with the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials) is discarded.
              # @return [Boolean, nil]
              attr_accessor :discarded
              # Indicates whether the card associated with the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials) is expired.
              # @return [Boolean, nil]
              attr_accessor :expired
              # IDs of the guest [entrances](https://www.seam.co/docs/low-level-apis/access-systems/retrieving-entrance-details) for the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials).
              # @return [Array<String>]
              attr_accessor :guest_acs_entrance_ids
              # Number of issued cards associated with the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials).
              # @return [Float, nil]
              attr_accessor :number_of_issued_cards
              # Indicates whether the card associated with the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials) is overridden.
              # @return [Boolean, nil]
              attr_accessor :overridden
              # Indicates whether the card associated with the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials) is overwritten.
              # @return [Boolean, nil]
              attr_accessor :overwritten
              # Indicates whether the card associated with the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials) is pending auto-update.
              # @return [Boolean, nil]
              attr_accessor :pending_auto_update
            end

            # Visionline-specific metadata for the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials).
            # @return [VisionlineMetadata, nil]
            resource_accessor :visionline_metadata, VisionlineMetadata
            # A number or string that physically identifies the card associated with the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials).
            # @return [String, nil]
            attr_accessor :card_number
            # Indicates whether the credential has been issued (encoded onto a card).
            # @return [Boolean, nil]
            attr_accessor :is_issued
            # Date and time at which the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials) was created.
            # @return [Time, nil]
            date_accessor :created_at
            # Date and time at which the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials) will stop being usable.
            # @return [Time, nil]
            date_accessor :ends_at
            # Date and time at which the [credential](https://www.seam.co/docs/low-level-apis/access-systems/managing-credentials) becomes usable.
            # @return [Time, nil]
            date_accessor :starts_at
          end

          class AcsCredentialOnSeam < BaseResource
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

            class Warnings < BaseResource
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
              # The PIN code that was assigned instead.
              # @return [String, nil]
              attr_accessor :new_code
              # The originally requested PIN code that could not be used.
              # @return [String, nil]
              attr_accessor :original_code
              # Date and time at which Seam created the warning.
              # @return [Time]
              date_accessor :created_at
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

          class Warnings < BaseResource
            # Indicates a warning related to scanning a credential.
            # @return [String]
            # Known values:
            # - `acs_credential_on_encoder_out_of_sync`
            # - `acs_credential_on_seam_not_found`
            attr_accessor :warning_code
            # Detailed description of the warning. Provides insights into the issue and potentially how to rectify it.
            # @return [String]
            attr_accessor :warning_message
          end

          # Snapshot of credential data read from the physical encoder.
          # @return [AcsCredentialOnEncoder, nil]
          resource_accessor :acs_credential_on_encoder, AcsCredentialOnEncoder
          # Corresponding credential data as stored on Seam and the access system.
          # @return [AcsCredentialOnSeam, nil]
          resource_accessor :acs_credential_on_seam, AcsCredentialOnSeam
          # Warnings related to scanning the credential, such as mismatches between the credential data currently encoded on the card and the corresponding data stored on Seam and the access system.
          # @return [Array<Warnings>]
          resource_list_accessor :warnings, Warnings
          # IDs of the [Access Grants](https://www.seam.co/docs/use-cases/granting-access/creating-an-access-grant) whose access methods use the credential on the scanned card. Use these to find the reservation or person the card belongs to. Empty when the card does not match a credential on Seam or the credential is not part of an Access Grant. A single card can belong to more than one Access Grant.
          # @return [Array<String>]
          attr_accessor :access_grant_ids
          # IDs of the access methods that use the credential on the scanned card. Empty when the card does not match a credential on Seam or the credential is not used by an access method.
          # @return [Array<String>]
          attr_accessor :access_method_ids
        end

        # @return [Error, nil]
        # Only present when `status` is `error`; `nil` otherwise.
        resource_accessor :error, Error
        available_only_for_statuses :error, ["error"]
        # Result of scanning a card. If the attempt was successful, includes a snapshot of credential data read from the physical encoder, the corresponding data stored on Seam and the access system, and any associated warnings.
        # @return [Result, nil]
        # Only present when `status` is `success`; `nil` otherwise.
        resource_accessor :result, Result
        available_only_for_statuses :result, ["success"]
        # ID of the action attempt.
        # @return [String]
        attr_accessor :action_attempt_id
        # Action attempt to track the status of scanning a credential.
        # @return [String]
        # Known values:
        # - `SCAN_CREDENTIAL`
        attr_accessor :action_type
        # @return [String]
        # Known values:
        # - `success`
        # - `pending`
        # - `error`
        attr_accessor :status
        # Date and time at which the action attempt was created.
        # @return [Time]
        date_accessor :created_at
      end

      # Encoding credential data from the physical encoder onto a card is pending.
      class EncodeCredential < ActionAttempt
        class Error < BaseResource
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Error type to indicate that the credential was deleted and can no longer be encoded.
          # @return [String]
          # Known values:
          # - `uncategorized_error`
          # - `action_attempt_expired`
          # - `no_credential_on_encoder`
          # - `incompatible_card_format`
          # - `credential_cannot_be_reissued`
          # - `encoder_not_online`
          # - `encoder_communication_timeout`
          # - `bridge_disconnected`
          # - `encoding_interrupted`
          # - `credential_deleted`
          attr_accessor :type
        end

        class Result < BaseResource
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

          class Warnings < BaseResource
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
            # The PIN code that was assigned instead.
            # @return [String, nil]
            attr_accessor :new_code
            # The originally requested PIN code that could not be used.
            # @return [String, nil]
            attr_accessor :original_code
            # Date and time at which Seam created the warning.
            # @return [Time]
            date_accessor :created_at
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

        # @return [Error, nil]
        # Only present when `status` is `error`; `nil` otherwise.
        resource_accessor :error, Error
        available_only_for_statuses :error, ["error"]
        # Result of an encoding attempt. If the attempt was successful, includes the credential data that was encoded onto the card.
        # @return [Result, nil]
        # Only present when `status` is `success`; `nil` otherwise.
        resource_accessor :result, Result
        available_only_for_statuses :result, ["success"]
        # ID of the action attempt.
        # @return [String]
        attr_accessor :action_attempt_id
        # Action attempt to track the status of encoding credential data from the physical encoder onto a card.
        # @return [String]
        # Known values:
        # - `ENCODE_CREDENTIAL`
        attr_accessor :action_type
        # @return [String]
        # Known values:
        # - `success`
        # - `pending`
        # - `error`
        attr_accessor :status
        # Date and time at which the action attempt was created.
        # @return [Time]
        date_accessor :created_at
      end

      # Scanning a physical card and assigning the credential is pending.
      class ScanToAssignCredential < ActionAttempt
        class Error < BaseResource
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Error type to indicate that there is no credential on the encoder.
          # @return [String]
          # Known values:
          # - `uncategorized_error`
          # - `action_attempt_expired`
          # - `no_credential_on_encoder`
          attr_accessor :type
        end

        class Result < BaseResource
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

          class Warnings < BaseResource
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
            # The PIN code that was assigned instead.
            # @return [String, nil]
            attr_accessor :new_code
            # The originally requested PIN code that could not be used.
            # @return [String, nil]
            attr_accessor :original_code
            # Date and time at which Seam created the warning.
            # @return [Time]
            date_accessor :created_at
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

        # @return [Error, nil]
        # Only present when `status` is `error`; `nil` otherwise.
        resource_accessor :error, Error
        available_only_for_statuses :error, ["error"]
        # Result of a scan to assign attempt. If the attempt was successful, includes the credential data that was scanned and assigned.
        # @return [Result, nil]
        # Only present when `status` is `success`; `nil` otherwise.
        resource_accessor :result, Result
        available_only_for_statuses :result, ["success"]
        # ID of the action attempt.
        # @return [String]
        attr_accessor :action_attempt_id
        # Action attempt to track the status of scanning a physical card and assigning the credential to an ACS user.
        # @return [String]
        # Known values:
        # - `SCAN_TO_ASSIGN_CREDENTIAL`
        attr_accessor :action_type
        # @return [String]
        # Known values:
        # - `success`
        # - `pending`
        # - `error`
        attr_accessor :status
        # Date and time at which the action attempt was created.
        # @return [Time]
        date_accessor :created_at
      end

      # Assigning a credential to an access method is pending.
      class AssignCredential < ActionAttempt
        class Error < BaseResource
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Error type to indicate that no matching credential was found.
          # @return [String]
          # Known values:
          # - `uncategorized_error`
          # - `action_attempt_expired`
          # - `credential_not_found`
          attr_accessor :type
        end

        class Result < BaseResource
          class Errors < BaseResource
            # Unique identifier of the type of error. Enables quick recognition and categorization of the issue.
            # @return [String]
            # Known values:
            # - `failed_to_issue`
            # - `access_not_provisioned`
            # - `failed_to_delete`
            attr_accessor :error_code
            # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
            # @return [String]
            attr_accessor :message
            # Date and time at which Seam created the error.
            # @return [Time]
            date_accessor :created_at
          end

          class PendingMutations < BaseResource
            class From < BaseResource
              # Previous end time for access.
              # @return [Time, nil]
              date_accessor :ends_at
              # Previous start time for access.
              # @return [Time, nil]
              date_accessor :starts_at
            end

            class To < BaseResource
              # New end time for access.
              # @return [Time, nil]
              date_accessor :ends_at
              # New start time for access.
              # @return [Time, nil]
              date_accessor :starts_at
            end

            # Previous access time configuration.
            # @return [From, nil]
            resource_accessor :from, From
            # New access time configuration.
            # @return [To, nil]
            resource_accessor :to, To
            # Detailed description of the mutation.
            # @return [String]
            attr_accessor :message
            # Mutation code to indicate that the access system has not yet received all the access this card needs, so the card is not ready to be encoded.
            # @return [String]
            # Known values:
            # - `provisioning_access`
            # - `revoking_access`
            # - `updating_access_times`
            # - `waiting_for_access_on_acs_system`
            attr_accessor :mutation_code
            # Date and time at which the mutation was created.
            # @return [Time]
            date_accessor :created_at
          end

          class Warnings < BaseResource
            # Detailed description of the warning. Provides insights into the issue and potentially how to rectify it.
            # @return [String]
            attr_accessor :message
            # Unique identifier of the type of warning. Enables quick recognition and categorization of the issue.
            # @return [String]
            # Known values:
            # - `being_deleted`
            # - `pulled_backup_access_code`
            # - `delay_in_issuing`
            # - `user_identity_missing_email_address`
            # - `user_identity_missing_phone_number`
            # - `requested_code_unavailable`
            # - `schedule_rounded_up`
            attr_accessor :warning_code
            # ID of the original access method from which this backup access method was split, if applicable.
            # @return [String, nil]
            attr_accessor :original_access_method_id
            # The PIN code that was assigned instead.
            # @return [String, nil]
            attr_accessor :new_code
            # The originally requested PIN code that could not be used.
            # @return [String, nil]
            attr_accessor :original_code
            # Date and time at which Seam created the warning.
            # @return [Time]
            date_accessor :created_at
          end

          # Errors associated with the [access method](https://www.seam.co/docs/use-cases/granting-access/creating-an-access-grant).
          # @return [Array<Errors>]
          resource_list_accessor :errors, Errors
          # Pending mutations for the [access method](https://www.seam.co/docs/use-cases/granting-access/creating-an-access-grant). Indicates operations that are in progress.
          # @return [Array<PendingMutations>]
          resource_list_accessor :pending_mutations, PendingMutations
          # Warnings associated with the [access method](https://www.seam.co/docs/use-cases/granting-access/creating-an-access-grant).
          # @return [Array<Warnings>]
          resource_list_accessor :warnings, Warnings
          # ID of the access method.
          # @return [String]
          attr_accessor :access_method_id
          # Token of the client session associated with the access method.
          # @return [String, nil]
          attr_accessor :client_session_token
          # The PIN code for code access methods. Can be null until the access method is first issued. The PIN can change after that, for example when the access method is reissued on a new device, and the `access_method.reissued` event carries the new PIN.
          # @return [String, nil]
          attr_accessor :code
          # ID of the customization profile associated with the access method.
          # @return [String, nil]
          attr_accessor :customization_profile_id
          # Display name of the access method.
          # @return [String]
          attr_accessor :display_name
          # Human-readable sentence describing where the access method sits in its relationship with the device or access system, for example `Ready for encoding`. For display only. The wording is not stable and is not an enumeration — it may change at any time, so never compare against or branch on it. To make decisions, read `is_issued`, `errors`, and `pending_mutations`.
          # @return [String]
          attr_accessor :display_status
          # URL of the Instant Key for mobile key access methods.
          # @return [String, nil]
          attr_accessor :instant_key_url
          # Indicates whether an existing card credential must be assigned to this access method before it can be issued. Only applies to card-mode access methods on systems that support credential assignment.
          # @return [Boolean, nil]
          attr_accessor :is_assignment_required
          # Indicates whether encoding with an card encoder is required to issue or reissue the plastic card associated with the access method.
          # @return [Boolean, nil]
          attr_accessor :is_encoding_required
          # Indicates whether the access method has been issued.
          # @return [Boolean]
          attr_accessor :is_issued
          # Indicates whether the access method is ready for card assignment. This is true when the access method is in card mode, has not yet been issued, and the system supports credential assignment.
          # @return [Boolean, nil]
          attr_accessor :is_ready_for_assignment
          # Indicates whether the access method is ready to be encoded. This is true when the card has not yet been issued and the access system has received all the access the card needs. While it is false, `pending_mutations` contains `waiting_for_access_on_acs_system`.
          # @return [Boolean, nil]
          attr_accessor :is_ready_for_encoding
          # Access method mode. Supported values: `code`, `card`, `mobile_key`, `cloud_key`, `qr_code`.
          # @return [String]
          # Known values:
          # - `code`
          # - `card`
          # - `mobile_key`
          # - `cloud_key`
          # - `qr_code`
          attr_accessor :mode
          # ID of the Seam workspace associated with the access method.
          # @return [String]
          attr_accessor :workspace_id
          # Date and time at which the access method was created.
          # @return [Time]
          date_accessor :created_at
          # Date and time at which the access method was issued.
          # @return [Time, nil]
          date_accessor :issued_at
        end

        # @return [Error, nil]
        # Only present when `status` is `error`; `nil` otherwise.
        resource_accessor :error, Error
        available_only_for_statuses :error, ["error"]
        # Result of assigning a credential. If successful, includes the updated access method with the assigned credential.
        # @return [Result, nil]
        # Only present when `status` is `success`; `nil` otherwise.
        resource_accessor :result, Result
        available_only_for_statuses :result, ["success"]
        # ID of the action attempt.
        # @return [String]
        attr_accessor :action_attempt_id
        # Action attempt to track the status of assigning a pre-registered card credential to an access method.
        # @return [String]
        # Known values:
        # - `ASSIGN_CREDENTIAL`
        attr_accessor :action_type
        # @return [String]
        # Known values:
        # - `success`
        # - `pending`
        # - `error`
        attr_accessor :status
        # Date and time at which the action attempt was created.
        # @return [Time]
        date_accessor :created_at
      end

      # Getting the QR code of an access method is pending.
      class GetQrCode < ActionAttempt
        class Error < BaseResource
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Error type to indicate that the QR code cannot be shown. The access method is not issued yet or was revoked, its Access Grant has ended, or the QR code that this action attempt returned has expired.
          # @return [String]
          # Known values:
          # - `uncategorized_error`
          # - `action_attempt_expired`
          # - `qr_code_unavailable`
          attr_accessor :type
        end

        class Result < BaseResource
          # ID of the access method that the QR code belongs to.
          # @return [String]
          attr_accessor :access_method_id
          # QR code as SVG markup, black on white, with a logo in the middle. Anyone who has it can open the door. Returned when you get the action attempt, for at most 10 minutes after it succeeds. Omitted when you list action attempts.
          # @return [String, nil]
          attr_accessor :svg
          # Date and time at which the QR code stops working. Request a new QR code shortly before then. Omitted when the QR code does not change, in which case you can print or email it.
          # @return [Time, nil]
          date_accessor :expires_at
        end

        # @return [Error, nil]
        # Only present when `status` is `error`; `nil` otherwise.
        resource_accessor :error, Error
        available_only_for_statuses :error, ["error"]
        # Result of getting the QR code of an access method.
        # @return [Result, nil]
        # Only present when `status` is `success`; `nil` otherwise.
        resource_accessor :result, Result
        available_only_for_statuses :result, ["success"]
        # ID of the action attempt.
        # @return [String]
        attr_accessor :action_attempt_id
        # Action attempt to track the status of getting the current QR code of an access method.
        # @return [String]
        # Known values:
        # - `GET_QR_CODE`
        attr_accessor :action_type
        # @return [String]
        # Known values:
        # - `success`
        # - `pending`
        # - `error`
        attr_accessor :status
        # Date and time at which the action attempt was created.
        # @return [Time]
        date_accessor :created_at
      end

      # Resetting a sandbox workspace is pending.
      class ResetSandboxWorkspace < ActionAttempt
        class Error < BaseResource
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Type of the error.
          # @return [String]
          attr_accessor :type
        end

        class Result < BaseResource
        end

        # Error associated with the action.
        # @return [Error, nil]
        # Only present when `status` is `error`; `nil` otherwise.
        resource_accessor :error, Error
        available_only_for_statuses :error, ["error"]
        # Result of the action.
        # @return [Result, nil]
        # Only present when `status` is `success`; `nil` otherwise.
        resource_accessor :result, Result
        available_only_for_statuses :result, ["success"]
        # ID of the action attempt.
        # @return [String]
        attr_accessor :action_attempt_id
        # Action attempt to track the status of resetting a sandbox workspace.
        # @return [String]
        # Known values:
        # - `RESET_SANDBOX_WORKSPACE`
        attr_accessor :action_type
        # @return [String]
        # Known values:
        # - `success`
        # - `pending`
        # - `error`
        attr_accessor :status
        # Date and time at which the action attempt was created.
        # @return [Time]
        date_accessor :created_at
      end

      # Setting the fan mode is pending.
      class SetFanMode < ActionAttempt
        class Error < BaseResource
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Type of the error.
          # @return [String]
          attr_accessor :type
        end

        class Result < BaseResource
        end

        # Error associated with the action.
        # @return [Error, nil]
        # Only present when `status` is `error`; `nil` otherwise.
        resource_accessor :error, Error
        available_only_for_statuses :error, ["error"]
        # Result of the action.
        # @return [Result, nil]
        # Only present when `status` is `success`; `nil` otherwise.
        resource_accessor :result, Result
        available_only_for_statuses :result, ["success"]
        # ID of the action attempt.
        # @return [String]
        attr_accessor :action_attempt_id
        # Action attempt to track the status of setting the fan mode on a thermostat.
        # @return [String]
        # Known values:
        # - `SET_FAN_MODE`
        attr_accessor :action_type
        # @return [String]
        # Known values:
        # - `success`
        # - `pending`
        # - `error`
        attr_accessor :status
        # Date and time at which the action attempt was created.
        # @return [Time]
        date_accessor :created_at
      end

      # Setting the HVAC mode is pending.
      class SetHvacMode < ActionAttempt
        class Error < BaseResource
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Type of the error.
          # @return [String]
          attr_accessor :type
        end

        class Result < BaseResource
        end

        # Error associated with the action.
        # @return [Error, nil]
        # Only present when `status` is `error`; `nil` otherwise.
        resource_accessor :error, Error
        available_only_for_statuses :error, ["error"]
        # Result of the action.
        # @return [Result, nil]
        # Only present when `status` is `success`; `nil` otherwise.
        resource_accessor :result, Result
        available_only_for_statuses :result, ["success"]
        # ID of the action attempt.
        # @return [String]
        attr_accessor :action_attempt_id
        # Action attempt to track the status of setting the HVAC mode on a thermostat.
        # @return [String]
        # Known values:
        # - `SET_HVAC_MODE`
        attr_accessor :action_type
        # @return [String]
        # Known values:
        # - `success`
        # - `pending`
        # - `error`
        attr_accessor :status
        # Date and time at which the action attempt was created.
        # @return [Time]
        date_accessor :created_at
      end

      # Activating a climate preset is pending.
      class ActivateClimatePreset < ActionAttempt
        class Error < BaseResource
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Type of the error.
          # @return [String]
          attr_accessor :type
        end

        class Result < BaseResource
        end

        # Error associated with the action.
        # @return [Error, nil]
        # Only present when `status` is `error`; `nil` otherwise.
        resource_accessor :error, Error
        available_only_for_statuses :error, ["error"]
        # Result of the action.
        # @return [Result, nil]
        # Only present when `status` is `success`; `nil` otherwise.
        resource_accessor :result, Result
        available_only_for_statuses :result, ["success"]
        # ID of the action attempt.
        # @return [String]
        attr_accessor :action_attempt_id
        # Action attempt to track the status of a climate preset activation.
        # @return [String]
        # Known values:
        # - `ACTIVATE_CLIMATE_PRESET`
        attr_accessor :action_type
        # @return [String]
        # Known values:
        # - `success`
        # - `pending`
        # - `error`
        attr_accessor :status
        # Date and time at which the action attempt was created.
        # @return [Time]
        date_accessor :created_at
      end

      # Activating the weekly program is pending.
      class ActivateWeeklyProgram < ActionAttempt
        class Error < BaseResource
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Type of the error.
          # @return [String]
          attr_accessor :type
        end

        class Result < BaseResource
        end

        # Error associated with the action.
        # @return [Error, nil]
        # Only present when `status` is `error`; `nil` otherwise.
        resource_accessor :error, Error
        available_only_for_statuses :error, ["error"]
        # Result of the action.
        # @return [Result, nil]
        # Only present when `status` is `success`; `nil` otherwise.
        resource_accessor :result, Result
        available_only_for_statuses :result, ["success"]
        # ID of the action attempt.
        # @return [String]
        attr_accessor :action_attempt_id
        # Action attempt to track the status of returning a thermostat to its weekly program.
        # @return [String]
        # Known values:
        # - `ACTIVATE_WEEKLY_PROGRAM`
        attr_accessor :action_type
        # @return [String]
        # Known values:
        # - `success`
        # - `pending`
        # - `error`
        attr_accessor :status
        # Date and time at which the action attempt was created.
        # @return [Time]
        date_accessor :created_at
      end

      # Simulating a keypad code entry is pending.
      class SimulateKeypadCodeEntry < ActionAttempt
        class Error < BaseResource
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Type of the error.
          # @return [String]
          attr_accessor :type
        end

        class Result < BaseResource
        end

        # Error associated with the action.
        # @return [Error, nil]
        # Only present when `status` is `error`; `nil` otherwise.
        resource_accessor :error, Error
        available_only_for_statuses :error, ["error"]
        # Result of the action.
        # @return [Result, nil]
        # Only present when `status` is `success`; `nil` otherwise.
        resource_accessor :result, Result
        available_only_for_statuses :result, ["success"]
        # ID of the action attempt.
        # @return [String]
        attr_accessor :action_attempt_id
        # Action attempt to track the status of simulating a keypad code entry.
        # @return [String]
        # Known values:
        # - `SIMULATE_KEYPAD_CODE_ENTRY`
        attr_accessor :action_type
        # @return [String]
        # Known values:
        # - `success`
        # - `pending`
        # - `error`
        attr_accessor :status
        # Date and time at which the action attempt was created.
        # @return [Time]
        date_accessor :created_at
      end

      # Simulating a manual lock action using a keypad is pending.
      class SimulateManualLockViaKeypad < ActionAttempt
        class Error < BaseResource
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Type of the error.
          # @return [String]
          attr_accessor :type
        end

        class Result < BaseResource
        end

        # Error associated with the action.
        # @return [Error, nil]
        # Only present when `status` is `error`; `nil` otherwise.
        resource_accessor :error, Error
        available_only_for_statuses :error, ["error"]
        # Result of the action.
        # @return [Result, nil]
        # Only present when `status` is `success`; `nil` otherwise.
        resource_accessor :result, Result
        available_only_for_statuses :result, ["success"]
        # ID of the action attempt.
        # @return [String]
        attr_accessor :action_attempt_id
        # Action attempt to track the status of simulating a manual lock action using a keypad.
        # @return [String]
        # Known values:
        # - `SIMULATE_MANUAL_LOCK_VIA_KEYPAD`
        attr_accessor :action_type
        # @return [String]
        # Known values:
        # - `success`
        # - `pending`
        # - `error`
        attr_accessor :status
        # Date and time at which the action attempt was created.
        # @return [Time]
        date_accessor :created_at
      end

      # Pushing thermostat weekly programs is pending.
      class PushThermostatPrograms < ActionAttempt
        class Error < BaseResource
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Type of the error.
          # @return [String]
          attr_accessor :type
        end

        class Result < BaseResource
        end

        # Error associated with the action.
        # @return [Error, nil]
        # Only present when `status` is `error`; `nil` otherwise.
        resource_accessor :error, Error
        available_only_for_statuses :error, ["error"]
        # Result of the action.
        # @return [Result, nil]
        # Only present when `status` is `success`; `nil` otherwise.
        resource_accessor :result, Result
        available_only_for_statuses :result, ["success"]
        # ID of the action attempt.
        # @return [String]
        attr_accessor :action_attempt_id
        # Action attempt to track the status of pushing thermostat programs.
        # @return [String]
        # Known values:
        # - `PUSH_THERMOSTAT_PROGRAMS`
        attr_accessor :action_type
        # @return [String]
        # Known values:
        # - `success`
        # - `pending`
        # - `error`
        attr_accessor :status
        # Date and time at which the action attempt was created.
        # @return [Time]
        date_accessor :created_at
      end

      # Configuring the auto-lock is pending.
      class ConfigureAutoLock < ActionAttempt
        class Error < BaseResource
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Type of the error.
          # @return [String]
          attr_accessor :type
        end

        class Result < BaseResource
        end

        # Error associated with the action.
        # @return [Error, nil]
        # Only present when `status` is `error`; `nil` otherwise.
        resource_accessor :error, Error
        available_only_for_statuses :error, ["error"]
        # Result of the action.
        # @return [Result, nil]
        # Only present when `status` is `success`; `nil` otherwise.
        resource_accessor :result, Result
        available_only_for_statuses :result, ["success"]
        # ID of the action attempt.
        # @return [String]
        attr_accessor :action_attempt_id
        # Action attempt to track the status of configuring the auto-lock on a lock.
        # @return [String]
        # Known values:
        # - `CONFIGURE_AUTO_LOCK`
        attr_accessor :action_type
        # @return [String]
        # Known values:
        # - `success`
        # - `pending`
        # - `error`
        attr_accessor :status
        # Date and time at which the action attempt was created.
        # @return [Time]
        date_accessor :created_at
      end

      # Converting an unmanaged access code to managed is pending.
      class ConvertAccessCodeToManaged < ActionAttempt
        class Error < BaseResource
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Type of the error.
          # @return [String]
          attr_accessor :type
        end

        class Result < BaseResource
        end

        # Error associated with the action.
        # @return [Error, nil]
        # Only present when `status` is `error`; `nil` otherwise.
        resource_accessor :error, Error
        available_only_for_statuses :error, ["error"]
        # Result of the action.
        # @return [Result, nil]
        # Only present when `status` is `success`; `nil` otherwise.
        resource_accessor :result, Result
        available_only_for_statuses :result, ["success"]
        # ID of the action attempt.
        # @return [String]
        attr_accessor :action_attempt_id
        # Action attempt to track the status of converting an unmanaged access code to a managed access code.
        # @return [String]
        # Known values:
        # - `CONVERT_ACCESS_CODE_TO_MANAGED`
        attr_accessor :action_type
        # @return [String]
        # Known values:
        # - `success`
        # - `pending`
        # - `error`
        attr_accessor :status
        # Date and time at which the action attempt was created.
        # @return [Time]
        date_accessor :created_at
      end

      # Setting the temperature controller mode is pending. The controller has not yet reported the requested state back.
      class SetTemperatureControllerMode < ActionAttempt
        class Error < BaseResource
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Type of the error.
          # @return [String]
          attr_accessor :type
        end

        class Result < BaseResource
        end

        # Error associated with the action.
        # @return [Error, nil]
        # Only present when `status` is `error`; `nil` otherwise.
        resource_accessor :error, Error
        available_only_for_statuses :error, ["error"]
        # Result of the action.
        # @return [Result, nil]
        # Only present when `status` is `success`; `nil` otherwise.
        resource_accessor :result, Result
        available_only_for_statuses :result, ["success"]
        # ID of the action attempt.
        # @return [String]
        attr_accessor :action_attempt_id
        # Action attempt to track the status of setting the mode of a temperature controller, such as heating pool or spa water to a set point or turning its heating off. The attempt succeeds only once the controller reports the requested state back.
        # @return [String]
        # Known values:
        # - `SET_TEMPERATURE_CONTROLLER_MODE`
        attr_accessor :action_type
        # @return [String]
        # Known values:
        # - `success`
        # - `pending`
        # - `error`
        attr_accessor :status
        # Date and time at which the action attempt was created.
        # @return [Time]
        date_accessor :created_at
      end

      class SyncAccessCodes < ActionAttempt
        class Error < BaseResource
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Type of the error.
          # @return [String]
          attr_accessor :type
        end

        class Result < BaseResource
        end

        # Error associated with the action.
        # @return [Error, nil]
        # Only present when `status` is `error`; `nil` otherwise.
        resource_accessor :error, Error
        available_only_for_statuses :error, ["error"]
        # Result of the action.
        # @return [Result, nil]
        # Only present when `status` is `success`; `nil` otherwise.
        resource_accessor :result, Result
        available_only_for_statuses :result, ["success"]
        # ID of the action attempt.
        # @return [String]
        attr_accessor :action_attempt_id
        # Syncing access codes is pending.
        # @return [String]
        # Known values:
        # - `SYNC_ACCESS_CODES`
        attr_accessor :action_type
        # @return [String]
        # Known values:
        # - `success`
        # - `pending`
        # - `error`
        attr_accessor :status
        # Date and time at which the action attempt was created.
        # @return [Time]
        date_accessor :created_at
      end

      class CreateAccessCode < ActionAttempt
        class Error < BaseResource
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Type of the error.
          # @return [String]
          attr_accessor :type
        end

        class Result < BaseResource
          # Created access code.
          # @return [Hash]
          attr_accessor :access_code
        end

        # Error associated with the action.
        # @return [Error, nil]
        # Only present when `status` is `error`; `nil` otherwise.
        resource_accessor :error, Error
        available_only_for_statuses :error, ["error"]
        # Result of the action.
        # @return [Result, nil]
        # Only present when `status` is `success`; `nil` otherwise.
        resource_accessor :result, Result
        available_only_for_statuses :result, ["success"]
        # ID of the action attempt.
        # @return [String]
        attr_accessor :action_attempt_id
        # Creating an access code is pending.
        # @return [String]
        # Known values:
        # - `CREATE_ACCESS_CODE`
        attr_accessor :action_type
        # @return [String]
        # Known values:
        # - `success`
        # - `pending`
        # - `error`
        attr_accessor :status
        # Date and time at which the action attempt was created.
        # @return [Time]
        date_accessor :created_at
      end

      class DeleteAccessCode < ActionAttempt
        class Error < BaseResource
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Type of the error.
          # @return [String]
          attr_accessor :type
        end

        class Result < BaseResource
        end

        # Error associated with the action.
        # @return [Error, nil]
        # Only present when `status` is `error`; `nil` otherwise.
        resource_accessor :error, Error
        available_only_for_statuses :error, ["error"]
        # Result of the action.
        # @return [Result, nil]
        # Only present when `status` is `success`; `nil` otherwise.
        resource_accessor :result, Result
        available_only_for_statuses :result, ["success"]
        # ID of the action attempt.
        # @return [String]
        attr_accessor :action_attempt_id
        # Deleting an access code is pending.
        # @return [String]
        # Known values:
        # - `DELETE_ACCESS_CODE`
        attr_accessor :action_type
        # @return [String]
        # Known values:
        # - `success`
        # - `pending`
        # - `error`
        attr_accessor :status
        # Date and time at which the action attempt was created.
        # @return [Time]
        date_accessor :created_at
      end

      class UpdateAccessCode < ActionAttempt
        class Error < BaseResource
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Type of the error.
          # @return [String]
          attr_accessor :type
        end

        class Result < BaseResource
          # Updated access code.
          # @return [Hash, nil]
          attr_accessor :access_code
        end

        # Error associated with the action.
        # @return [Error, nil]
        # Only present when `status` is `error`; `nil` otherwise.
        resource_accessor :error, Error
        available_only_for_statuses :error, ["error"]
        # Result of the action.
        # @return [Result, nil]
        # Only present when `status` is `success`; `nil` otherwise.
        resource_accessor :result, Result
        available_only_for_statuses :result, ["success"]
        # ID of the action attempt.
        # @return [String]
        attr_accessor :action_attempt_id
        # Updating an access code is pending.
        # @return [String]
        # Known values:
        # - `UPDATE_ACCESS_CODE`
        attr_accessor :action_type
        # @return [String]
        # Known values:
        # - `success`
        # - `pending`
        # - `error`
        attr_accessor :status
        # Date and time at which the action attempt was created.
        # @return [Time]
        date_accessor :created_at
      end

      class CreateNoiseThreshold < ActionAttempt
        class Error < BaseResource
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Type of the error.
          # @return [String]
          attr_accessor :type
        end

        class Result < BaseResource
          # Created noise threshold.
          # @return [Hash]
          attr_accessor :noise_threshold
        end

        # Error associated with the action.
        # @return [Error, nil]
        # Only present when `status` is `error`; `nil` otherwise.
        resource_accessor :error, Error
        available_only_for_statuses :error, ["error"]
        # Result of the action.
        # @return [Result, nil]
        # Only present when `status` is `success`; `nil` otherwise.
        resource_accessor :result, Result
        available_only_for_statuses :result, ["success"]
        # ID of the action attempt.
        # @return [String]
        attr_accessor :action_attempt_id
        # Creating a noise threshold is pending.
        # @return [String]
        # Known values:
        # - `CREATE_NOISE_THRESHOLD`
        attr_accessor :action_type
        # @return [String]
        # Known values:
        # - `success`
        # - `pending`
        # - `error`
        attr_accessor :status
        # Date and time at which the action attempt was created.
        # @return [Time]
        date_accessor :created_at
      end

      class DeleteNoiseThreshold < ActionAttempt
        class Error < BaseResource
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Type of the error.
          # @return [String]
          attr_accessor :type
        end

        class Result < BaseResource
        end

        # Error associated with the action.
        # @return [Error, nil]
        # Only present when `status` is `error`; `nil` otherwise.
        resource_accessor :error, Error
        available_only_for_statuses :error, ["error"]
        # Result of the action.
        # @return [Result, nil]
        # Only present when `status` is `success`; `nil` otherwise.
        resource_accessor :result, Result
        available_only_for_statuses :result, ["success"]
        # ID of the action attempt.
        # @return [String]
        attr_accessor :action_attempt_id
        # Deleting a noise threshold is pending.
        # @return [String]
        # Known values:
        # - `DELETE_NOISE_THRESHOLD`
        attr_accessor :action_type
        # @return [String]
        # Known values:
        # - `success`
        # - `pending`
        # - `error`
        attr_accessor :status
        # Date and time at which the action attempt was created.
        # @return [Time]
        date_accessor :created_at
      end

      class UpdateNoiseThreshold < ActionAttempt
        class Error < BaseResource
          # Detailed description of the error. Provides insights into the issue and potentially how to rectify it.
          # @return [String]
          attr_accessor :message
          # Type of the error.
          # @return [String]
          attr_accessor :type
        end

        class Result < BaseResource
          # Updated noise threshold.
          # @return [Hash]
          attr_accessor :noise_threshold
        end

        # Error associated with the action.
        # @return [Error, nil]
        # Only present when `status` is `error`; `nil` otherwise.
        resource_accessor :error, Error
        available_only_for_statuses :error, ["error"]
        # Result of the action.
        # @return [Result, nil]
        # Only present when `status` is `success`; `nil` otherwise.
        resource_accessor :result, Result
        available_only_for_statuses :result, ["success"]
        # ID of the action attempt.
        # @return [String]
        attr_accessor :action_attempt_id
        # Updating a noise threshold is pending.
        # @return [String]
        # Known values:
        # - `UPDATE_NOISE_THRESHOLD`
        attr_accessor :action_type
        # @return [String]
        # Known values:
        # - `success`
        # - `pending`
        # - `error`
        attr_accessor :status
        # Date and time at which the action attempt was created.
        # @return [Time]
        date_accessor :created_at
      end

      # @return [Error, nil]
      # Only present when `status` is `error`; `nil` otherwise.
      resource_accessor :error, Error
      available_only_for_statuses :error, ["error"]
      # @return [Result, nil]
      # Only present when `status` is `success`; `nil` otherwise.
      resource_accessor :result, Result
      available_only_for_statuses :result, ["success"]
      # ID of the action attempt.
      # @return [String]
      attr_accessor :action_attempt_id
      # @return [String]
      # Known values:
      # - `GET_CAMERA_CLIP`
      # - `GET_CAMERA_IMAGE`
      # - `LOCK_DOOR`
      # - `UNLOCK_DOOR`
      # - `SCAN_CREDENTIAL`
      # - `ENCODE_CREDENTIAL`
      # - `SCAN_TO_ASSIGN_CREDENTIAL`
      # - `ASSIGN_CREDENTIAL`
      # - `GET_QR_CODE`
      # - `RESET_SANDBOX_WORKSPACE`
      # - `SET_FAN_MODE`
      # - `SET_HVAC_MODE`
      # - `ACTIVATE_CLIMATE_PRESET`
      # - `ACTIVATE_WEEKLY_PROGRAM`
      # - `SIMULATE_KEYPAD_CODE_ENTRY`
      # - `SIMULATE_MANUAL_LOCK_VIA_KEYPAD`
      # - `PUSH_THERMOSTAT_PROGRAMS`
      # - `CONFIGURE_AUTO_LOCK`
      # - `CONVERT_ACCESS_CODE_TO_MANAGED`
      # - `SET_TEMPERATURE_CONTROLLER_MODE`
      # - `SYNC_ACCESS_CODES`
      # - `CREATE_ACCESS_CODE`
      # - `DELETE_ACCESS_CODE`
      # - `UPDATE_ACCESS_CODE`
      # - `CREATE_NOISE_THRESHOLD`
      # - `DELETE_NOISE_THRESHOLD`
      # - `UPDATE_NOISE_THRESHOLD`
      attr_accessor :action_type
      # @return [String]
      # Known values:
      # - `success`
      # - `pending`
      # - `error`
      attr_accessor :status

      # Date and time at which the action attempt was created.
      # @return [Time]
      date_accessor :created_at

      discriminated_by :action_type, {
        "GET_CAMERA_CLIP" => GetCameraClip,
        "GET_CAMERA_IMAGE" => GetCameraImage,
        "LOCK_DOOR" => LockDoor,
        "UNLOCK_DOOR" => UnlockDoor,
        "SCAN_CREDENTIAL" => ScanCredential,
        "ENCODE_CREDENTIAL" => EncodeCredential,
        "SCAN_TO_ASSIGN_CREDENTIAL" => ScanToAssignCredential,
        "ASSIGN_CREDENTIAL" => AssignCredential,
        "GET_QR_CODE" => GetQrCode,
        "RESET_SANDBOX_WORKSPACE" => ResetSandboxWorkspace,
        "SET_FAN_MODE" => SetFanMode,
        "SET_HVAC_MODE" => SetHvacMode,
        "ACTIVATE_CLIMATE_PRESET" => ActivateClimatePreset,
        "ACTIVATE_WEEKLY_PROGRAM" => ActivateWeeklyProgram,
        "SIMULATE_KEYPAD_CODE_ENTRY" => SimulateKeypadCodeEntry,
        "SIMULATE_MANUAL_LOCK_VIA_KEYPAD" => SimulateManualLockViaKeypad,
        "PUSH_THERMOSTAT_PROGRAMS" => PushThermostatPrograms,
        "CONFIGURE_AUTO_LOCK" => ConfigureAutoLock,
        "CONVERT_ACCESS_CODE_TO_MANAGED" => ConvertAccessCodeToManaged,
        "SET_TEMPERATURE_CONTROLLER_MODE" => SetTemperatureControllerMode,
        "SYNC_ACCESS_CODES" => SyncAccessCodes,
        "CREATE_ACCESS_CODE" => CreateAccessCode,
        "DELETE_ACCESS_CODE" => DeleteAccessCode,
        "UPDATE_ACCESS_CODE" => UpdateAccessCode,
        "CREATE_NOISE_THRESHOLD" => CreateNoiseThreshold,
        "DELETE_NOISE_THRESHOLD" => DeleteNoiseThreshold,
        "UPDATE_NOISE_THRESHOLD" => UpdateNoiseThreshold
      }.freeze
    end
  end
end
