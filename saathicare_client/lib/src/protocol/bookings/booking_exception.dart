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

/// Friendly domain error thrown by BookingEndpoint for expected failures.
abstract class BookingException
    implements
        _isc.SerializableException,
        _isc.SerializableModel,
        _isc.ProtocolSerialization {
  BookingException._({
    required this.message,
    required this.errorCode,
  });

  factory BookingException({
    required String message,
    required String errorCode,
  }) = _BookingExceptionImpl;

  factory BookingException.fromJson(Map<String, dynamic> jsonSerialization) {
    return BookingException(
      message: jsonSerialization['message'] as String,
      errorCode: jsonSerialization['errorCode'] as String,
    );
  }

  String message;

  String errorCode;

  /// Returns a shallow copy of this [BookingException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BookingException copyWith({
    String? message,
    String? errorCode,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BookingException',
      'message': message,
      'errorCode': errorCode,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BookingException',
      'message': message,
      'errorCode': errorCode,
    };
  }

  @override
  String toString() {
    return 'BookingException(message: $message, errorCode: $errorCode)';
  }
}

class _BookingExceptionImpl extends BookingException {
  _BookingExceptionImpl({
    required String message,
    required String errorCode,
  }) : super._(
         message: message,
         errorCode: errorCode,
       );

  /// Returns a shallow copy of this [BookingException]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BookingException copyWith({
    String? message,
    String? errorCode,
  }) {
    return BookingException(
      message: message ?? this.message,
      errorCode: errorCode ?? this.errorCode,
    );
  }
}
