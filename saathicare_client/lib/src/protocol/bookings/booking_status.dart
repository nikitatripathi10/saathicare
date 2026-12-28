/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:serverpod_client/serverpod_client.dart' as _isc;

/// Ordered lifecycle statuses for a SaathiCare companion booking.
/// Active transitions are strictly forward-only with no skipping allowed:
/// requested -> accepted -> reached -> inQueue -> withDoctor -> done
/// A visit may also transition to cancelled before completion.
enum BookingStatus implements _isc.SerializableModel {
  requested,
  accepted,
  reached,
  inQueue,
  withDoctor,
  done,
  cancelled;

  static BookingStatus fromJson(String name) {
    switch (name) {
      case 'requested':
        return BookingStatus.requested;
      case 'accepted':
        return BookingStatus.accepted;
      case 'reached':
        return BookingStatus.reached;
      case 'inQueue':
        return BookingStatus.inQueue;
      case 'withDoctor':
        return BookingStatus.withDoctor;
      case 'done':
        return BookingStatus.done;
      case 'cancelled':
        return BookingStatus.cancelled;
      default:
        throw ArgumentError(
          'Value "$name" cannot be converted to "BookingStatus"',
        );
    }
  }

  @override
  String toJson() => name;

  @override
  String toString() => name;
}
