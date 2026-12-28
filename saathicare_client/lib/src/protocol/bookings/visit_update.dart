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

/// A chronological care-log message attached to a booking (live updates & notes).
abstract class VisitUpdate
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  VisitUpdate._({
    this.id,
    required this.bookingId,
    required this.senderRole,
    required this.senderName,
    required this.message,
    required this.createdAt,
  });

  factory VisitUpdate({
    int? id,
    required int bookingId,
    required String senderRole,
    required String senderName,
    required String message,
    required DateTime createdAt,
  }) = _VisitUpdateImpl;

  factory VisitUpdate.fromJson(Map<String, dynamic> jsonSerialization) {
    return VisitUpdate(
      id: jsonSerialization['id'] as int?,
      bookingId: jsonSerialization['bookingId'] as int,
      senderRole: jsonSerialization['senderRole'] as String,
      senderName: jsonSerialization['senderName'] as String,
      message: jsonSerialization['message'] as String,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  /// The database id, set if the object has been inserted into the
  /// database or if it has been fetched from the database. Otherwise,
  /// the id will be null.
  int? id;

  int bookingId;

  String senderRole;

  String senderName;

  String message;

  DateTime createdAt;

  /// Returns a shallow copy of this [VisitUpdate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  VisitUpdate copyWith({
    int? id,
    int? bookingId,
    String? senderRole,
    String? senderName,
    String? message,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'VisitUpdate',
      if (id != null) 'id': id,
      'bookingId': bookingId,
      'senderRole': senderRole,
      'senderName': senderName,
      'message': message,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'VisitUpdate',
      if (id != null) 'id': id,
      'bookingId': bookingId,
      'senderRole': senderRole,
      'senderName': senderName,
      'message': message,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _VisitUpdateImpl extends VisitUpdate {
  _VisitUpdateImpl({
    int? id,
    required int bookingId,
    required String senderRole,
    required String senderName,
    required String message,
    required DateTime createdAt,
  }) : super._(
         id: id,
         bookingId: bookingId,
         senderRole: senderRole,
         senderName: senderName,
         message: message,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [VisitUpdate]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  VisitUpdate copyWith({
    Object? id = _Undefined,
    int? bookingId,
    String? senderRole,
    String? senderName,
    String? message,
    DateTime? createdAt,
  }) {
    return VisitUpdate(
      id: id is int? ? id : this.id,
      bookingId: bookingId ?? this.bookingId,
      senderRole: senderRole ?? this.senderRole,
      senderName: senderName ?? this.senderName,
      message: message ?? this.message,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
