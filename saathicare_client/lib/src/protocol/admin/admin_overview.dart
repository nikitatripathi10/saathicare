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
import 'package:saathicare_client/src/protocol/protocol.dart' as _iql48k66;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../admin/admin_booking_summary.dart' as _ijydbk8t;
import '../admin/category_stat.dart' as _ia6mv3ls;

/// Live KPI snapshot pushed to the SaathiCare Operations Admin Console.
abstract class AdminOverview
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AdminOverview._({
    required this.totalBookings,
    required this.openCount,
    required this.activeCount,
    required this.completedCount,
    required this.cancelledCount,
    required this.sosAlertCount,
    required this.verifiedCompanions,
    required this.pendingCompanions,
    required this.averageRating,
    required this.ratedCount,
    required this.categoryBreakdown,
    required this.recentVisits,
    required this.generatedAt,
  });

  factory AdminOverview({
    required int totalBookings,
    required int openCount,
    required int activeCount,
    required int completedCount,
    required int cancelledCount,
    required int sosAlertCount,
    required int verifiedCompanions,
    required int pendingCompanions,
    required double averageRating,
    required int ratedCount,
    required List<_ia6mv3ls.CategoryStat> categoryBreakdown,
    required List<_ijydbk8t.AdminBookingSummary> recentVisits,
    required DateTime generatedAt,
  }) = _AdminOverviewImpl;

  factory AdminOverview.fromJson(Map<String, dynamic> jsonSerialization) {
    return AdminOverview(
      totalBookings: jsonSerialization['totalBookings'] as int,
      openCount: jsonSerialization['openCount'] as int,
      activeCount: jsonSerialization['activeCount'] as int,
      completedCount: jsonSerialization['completedCount'] as int,
      cancelledCount: jsonSerialization['cancelledCount'] as int,
      sosAlertCount: jsonSerialization['sosAlertCount'] as int,
      verifiedCompanions: jsonSerialization['verifiedCompanions'] as int,
      pendingCompanions: jsonSerialization['pendingCompanions'] as int,
      averageRating: (jsonSerialization['averageRating'] as num).toDouble(),
      ratedCount: jsonSerialization['ratedCount'] as int,
      categoryBreakdown: _iql48k66.Protocol()
          .deserialize<List<_ia6mv3ls.CategoryStat>>(
            jsonSerialization['categoryBreakdown'],
          ),
      recentVisits: _iql48k66.Protocol()
          .deserialize<List<_ijydbk8t.AdminBookingSummary>>(
            jsonSerialization['recentVisits'],
          ),
      generatedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['generatedAt'],
      ),
    );
  }

  int totalBookings;

  int openCount;

  int activeCount;

  int completedCount;

  int cancelledCount;

  int sosAlertCount;

  int verifiedCompanions;

  int pendingCompanions;

  double averageRating;

  int ratedCount;

  List<_ia6mv3ls.CategoryStat> categoryBreakdown;

  List<_ijydbk8t.AdminBookingSummary> recentVisits;

  DateTime generatedAt;

  /// Returns a shallow copy of this [AdminOverview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AdminOverview copyWith({
    int? totalBookings,
    int? openCount,
    int? activeCount,
    int? completedCount,
    int? cancelledCount,
    int? sosAlertCount,
    int? verifiedCompanions,
    int? pendingCompanions,
    double? averageRating,
    int? ratedCount,
    List<_ia6mv3ls.CategoryStat>? categoryBreakdown,
    List<_ijydbk8t.AdminBookingSummary>? recentVisits,
    DateTime? generatedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AdminOverview',
      'totalBookings': totalBookings,
      'openCount': openCount,
      'activeCount': activeCount,
      'completedCount': completedCount,
      'cancelledCount': cancelledCount,
      'sosAlertCount': sosAlertCount,
      'verifiedCompanions': verifiedCompanions,
      'pendingCompanions': pendingCompanions,
      'averageRating': averageRating,
      'ratedCount': ratedCount,
      'categoryBreakdown': categoryBreakdown.toJson(
        valueToJson: (v) => v.toJson(),
      ),
      'recentVisits': recentVisits.toJson(valueToJson: (v) => v.toJson()),
      'generatedAt': generatedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AdminOverview',
      'totalBookings': totalBookings,
      'openCount': openCount,
      'activeCount': activeCount,
      'completedCount': completedCount,
      'cancelledCount': cancelledCount,
      'sosAlertCount': sosAlertCount,
      'verifiedCompanions': verifiedCompanions,
      'pendingCompanions': pendingCompanions,
      'averageRating': averageRating,
      'ratedCount': ratedCount,
      'categoryBreakdown': categoryBreakdown.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'recentVisits': recentVisits.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'generatedAt': generatedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AdminOverviewImpl extends AdminOverview {
  _AdminOverviewImpl({
    required int totalBookings,
    required int openCount,
    required int activeCount,
    required int completedCount,
    required int cancelledCount,
    required int sosAlertCount,
    required int verifiedCompanions,
    required int pendingCompanions,
    required double averageRating,
    required int ratedCount,
    required List<_ia6mv3ls.CategoryStat> categoryBreakdown,
    required List<_ijydbk8t.AdminBookingSummary> recentVisits,
    required DateTime generatedAt,
  }) : super._(
         totalBookings: totalBookings,
         openCount: openCount,
         activeCount: activeCount,
         completedCount: completedCount,
         cancelledCount: cancelledCount,
         sosAlertCount: sosAlertCount,
         verifiedCompanions: verifiedCompanions,
         pendingCompanions: pendingCompanions,
         averageRating: averageRating,
         ratedCount: ratedCount,
         categoryBreakdown: categoryBreakdown,
         recentVisits: recentVisits,
         generatedAt: generatedAt,
       );

  /// Returns a shallow copy of this [AdminOverview]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AdminOverview copyWith({
    int? totalBookings,
    int? openCount,
    int? activeCount,
    int? completedCount,
    int? cancelledCount,
    int? sosAlertCount,
    int? verifiedCompanions,
    int? pendingCompanions,
    double? averageRating,
    int? ratedCount,
    List<_ia6mv3ls.CategoryStat>? categoryBreakdown,
    List<_ijydbk8t.AdminBookingSummary>? recentVisits,
    DateTime? generatedAt,
  }) {
    return AdminOverview(
      totalBookings: totalBookings ?? this.totalBookings,
      openCount: openCount ?? this.openCount,
      activeCount: activeCount ?? this.activeCount,
      completedCount: completedCount ?? this.completedCount,
      cancelledCount: cancelledCount ?? this.cancelledCount,
      sosAlertCount: sosAlertCount ?? this.sosAlertCount,
      verifiedCompanions: verifiedCompanions ?? this.verifiedCompanions,
      pendingCompanions: pendingCompanions ?? this.pendingCompanions,
      averageRating: averageRating ?? this.averageRating,
      ratedCount: ratedCount ?? this.ratedCount,
      categoryBreakdown:
          categoryBreakdown ??
          this.categoryBreakdown.map((e0) => e0.copyWith()).toList(),
      recentVisits:
          recentVisits ?? this.recentVisits.map((e0) => e0.copyWith()).toList(),
      generatedAt: generatedAt ?? this.generatedAt,
    );
  }
}
