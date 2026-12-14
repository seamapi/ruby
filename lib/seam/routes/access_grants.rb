# frozen_string_literal: true

module Seam
  module Clients
    class AccessGrants
      def initialize(client:, defaults:)
        @client = client
        @defaults = defaults
      end

      def unmanaged
        @unmanaged ||= Seam::Clients::AccessGrantsUnmanaged.new(client: @client, defaults: @defaults)
      end

      # Creates a new [Access Grant](https://www.seam.co/docs/use-cases/granting-access). Access Grants are the default and recommended way to grant a user access to any physical space, irrespective of the locking hardware. They work with both standalone smart locks (using `device_ids`) and access control systems (using `acs_entrance_ids` or `space_ids`), and can issue PIN codes, key cards, and mobile keys through a single request.
      # @param requested_access_methods [Array<Hash>]
      # @param access_grant_key [String, nil] Unique key for the access grant within the workspace.
      # @param acs_entrance_ids [Array<String>, nil] Set of IDs of the [entrances](https://www.seam.co/docs/api/acs/systems/list) to which access is being granted.
      # @param customer_key [String, nil] Customer key of the customer that owns the new Access Grant. The spaces, devices, and entrances must belong to this customer or to no customer. Not allowed with a client session that already belongs to a customer.
      # @param customization_profile_id [String, nil] ID of the customization profile to apply to the Access Grant and its access methods.
      # @param device_ids [Array<String>, nil] Set of IDs of the [devices](https://www.seam.co/docs/api/devices/list) to which access is being granted.
      # @param ends_at [String, Seam::Null, nil] Date and time at which the validity of the new grant ends, in [ISO 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format. Must be a time in the future and after `starts_at`.
      # @param name [String, Seam::Null, nil] Name for the access grant.
      # @param reservation_key [String, nil] Reservation key for the access grant.
      # @param space_ids [Array<String>, nil] Set of IDs of existing spaces to which access is being granted.
      # @param space_keys [Array<String>, nil] Set of keys of existing spaces to which access is being granted.
      # @param starts_at [String, nil] Date and time at which the validity of the new grant starts, in [ISO 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format.
      # @param user_identity [Hash, nil] When used, creates a new user identity with the given details, and grants them access.
      # @param user_identity_id [String, nil] ID of user identity for whom access is being granted.
      # @param workflow_key [String, nil] Your key for the workflow this Access Grant belongs to, for example a guest stay and the cleaning and inspection visits that serve it. Access codes that Access Grants with the same `workflow_key` place on the same device use credits once, for Access Grants created within 30 days of the first one with that key. Access Grants created from reservations you push with `/customers/push_data` are billed by reservation and do not share credits with Access Grants created here.
      # @return [Seam::Resources::AccessGrant] OK
      def create(requested_access_methods:, access_grant_key: nil, acs_entrance_ids: nil, customer_key: nil, customization_profile_id: nil, device_ids: nil, ends_at: nil, name: nil, reservation_key: nil, space_ids: nil, space_keys: nil, starts_at: nil, user_identity: nil, user_identity_id: nil, workflow_key: nil)
        res = @client.post("/access_grants/create", {requested_access_methods: requested_access_methods, access_grant_key: access_grant_key, acs_entrance_ids: acs_entrance_ids, customer_key: customer_key, customization_profile_id: customization_profile_id, device_ids: device_ids, ends_at: ends_at, name: name, reservation_key: reservation_key, space_ids: space_ids, space_keys: space_keys, starts_at: starts_at, user_identity: user_identity, user_identity_id: user_identity_id, workflow_key: workflow_key}.compact)

        Seam::Resources::AccessGrant.from_http_response(res, "access_grant", "/access_grants/create")
      end

      # Delete an Access Grant.
      # @param access_grant_id [String] ID of Access Grant to delete.
      # @return [nil] OK
      def delete(access_grant_id:)
        @client.delete("/access_grants/delete", {access_grant_id: access_grant_id}.compact)

        nil
      end

      # Get an Access Grant.
      # @param access_grant_id [String, nil] ID of Access Grant to get.
      # @param access_grant_key [String, nil] Unique key of Access Grant to get.
      # @return [Seam::Resources::AccessGrant] OK
      def get(access_grant_id: nil, access_grant_key: nil)
        Seam::RequestParameters.require_at_least_one(
          "/access_grants/get",
          {access_grant_id: access_grant_id, access_grant_key: access_grant_key},
          [:access_grant_id, :access_grant_key]
        )

        res = @client.get("/access_grants/get", {access_grant_id: access_grant_id, access_grant_key: access_grant_key}.compact)

        Seam::Resources::AccessGrant.from_http_response(res, "access_grant", "/access_grants/get")
      end

      # Gets all related resources for one or more Access Grants.
      # @param access_grant_ids [Array<String>, nil] IDs of the access grants that you want to get along with their related resources.
      # @param access_grant_keys [Array<String>, nil] Keys of the access grants that you want to get along with their related resources.
      # @param exclude [Array<String>, nil]
      # @param include [Array<String>, nil]
      # @return [Seam::Resources::Batch] OK
      def get_related(access_grant_ids: nil, access_grant_keys: nil, exclude: nil, include: nil)
        Seam::RequestParameters.require_at_least_one(
          "/access_grants/get_related",
          {access_grant_ids: access_grant_ids, access_grant_keys: access_grant_keys, exclude: exclude, include: include},
          [:access_grant_ids, :access_grant_keys, :exclude, :include]
        )

        res = @client.get("/access_grants/get_related", {access_grant_ids: access_grant_ids, access_grant_keys: access_grant_keys, exclude: exclude, include: include}.compact)

        Seam::Resources::Batch.from_http_response(res, "batch", "/access_grants/get_related")
      end

      # Gets an Access Grant.
      # @param access_code_id [String, nil] ID of the access code by which you want to filter the list of Access Grants.
      # @param access_grant_ids [Array<String>, nil] IDs of the access grants to retrieve.
      # @param access_grant_key [String, Seam::Null, nil] Filter Access Grants by access_grant_key. Use null to filter for Access Grants without an access_grant_key.
      # @param acs_entrance_id [String, nil] ID of the entrance by which you want to filter the list of Access Grants.
      # @param acs_system_id [String, nil] ID of the access system by which you want to filter the list of Access Grants.
      # @param customer_key [String, nil] Customer key for which you want to list access grants.
      # @param device_id [String, nil] ID of the device by which you want to filter the list of Access Grants.
      # @param limit [Float, nil] Numerical limit on the number of access grants to return.
      # @param page_cursor [String, Seam::Null, nil] Identifies the specific page of results to return, obtained from the previous page's `next_page_cursor`.
      # @param reservation_key [String, nil] Filter Access Grants by reservation_key.
      # @param search [String, nil] String for which to search. Filters returned Access Grants to include all records that satisfy a partial match using `name`, `access_grant_key`, `reservation_key`, `access_grant_id`, `user_identity_id`, `user_identity_full_name`, `user_identity_email_address` or `user_identity_phone_number`.
      # @param space_id [String, nil] ID of the space by which you want to filter the list of Access Grants.
      # @param user_identity_id [String, nil] ID of user identity by which you want to filter the list of Access Grants.
      # @return [Seam::Resources::AccessGrant] OK
      def list(access_code_id: nil, access_grant_ids: nil, access_grant_key: nil, acs_entrance_id: nil, acs_system_id: nil, customer_key: nil, device_id: nil, limit: nil, page_cursor: nil, reservation_key: nil, search: nil, space_id: nil, user_identity_id: nil)
        res = @client.get("/access_grants/list", {access_code_id: access_code_id, access_grant_ids: access_grant_ids, access_grant_key: access_grant_key, acs_entrance_id: acs_entrance_id, acs_system_id: acs_system_id, customer_key: customer_key, device_id: device_id, limit: limit, page_cursor: page_cursor, reservation_key: reservation_key, search: search, space_id: space_id, user_identity_id: user_identity_id}.compact)

        Seam::Resources::AccessGrant.list_from_http_response(res, "access_grants", "/access_grants/list")
      end

      # Adds additional requested access methods to an existing Access Grant.
      # @param access_grant_id [String] ID of the Access Grant to add access methods to.
      # @param requested_access_methods [Array<Hash>] Array of requested access methods to add to the access grant.
      # @return [Seam::Resources::AccessGrant] OK
      def request_access_methods(access_grant_id:, requested_access_methods:)
        res = @client.post("/access_grants/request_access_methods", {access_grant_id: access_grant_id, requested_access_methods: requested_access_methods}.compact)

        Seam::Resources::AccessGrant.from_http_response(res, "access_grant", "/access_grants/request_access_methods")
      end

      # Updates an existing Access Grant's time window.
      # @param access_grant_id [String, nil] ID of the Access Grant to update. Provide either `access_grant_id` or `access_grant_key`.
      # @param access_grant_key [String, nil] Key of the Access Grant to update. Provide either `access_grant_id` or `access_grant_key`.
      # @param ends_at [Time, Seam::Null, nil] Date and time at which the validity of the grant ends, in [ISO 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format. Must be a time in the future and after `starts_at`.
      # @param name [String, Seam::Null, nil] Display name for the access grant.
      # @param starts_at [Time, nil] Date and time at which the validity of the grant starts, in [ISO 8601](https://www.iso.org/iso-8601-date-and-time-format.html) format.
      # @return [nil] OK
      def update(access_grant_id: nil, access_grant_key: nil, ends_at: nil, name: nil, starts_at: nil)
        Seam::RequestParameters.require_at_least_one(
          "/access_grants/update",
          {access_grant_id: access_grant_id, access_grant_key: access_grant_key, ends_at: ends_at, name: name, starts_at: starts_at},
          [:access_grant_id, :access_grant_key, :ends_at, :name, :starts_at]
        )

        @client.patch("/access_grants/update", {access_grant_id: access_grant_id, access_grant_key: access_grant_key, ends_at: ends_at, name: name, starts_at: starts_at}.compact)

        nil
      end
    end
  end
end
