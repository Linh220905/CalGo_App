import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:live_activities/live_activities_platform_interface.dart';
import 'package:live_activities/models/alert_config.dart';
import 'package:live_activities/models/live_activity_state.dart';
import 'package:calgo/services/widget_sync_service.dart';

class _FakeLiveActivitiesPlatform extends LiveActivitiesPlatform {
  final Map<String, LiveActivityState> activities = {};
  final List<String> calls = [];
  int _nextId = 1;
  bool supported = true;
  bool enabled = true;
  bool throwOnUpdate = false;

  /// If set, `getAllActivities()` returns empty for the first N calls,
  /// then populates [hydratedActivities].
  int emptyHydrationCallsRemaining = 0;
  Map<String, LiveActivityState>? hydratedActivities;

  /// Optional extra activity that appears right after `createActivity`.
  String? injectExtraIdAfterCreate;

  @override
  Future init(String appGroupId, {String? urlScheme}) async {
    calls.add('init:$appGroupId');
  }

  @override
  Future<bool> areActivitiesSupported() async => supported;

  @override
  Future<bool> areActivitiesEnabled() async => enabled;

  @override
  Future<Map<String, LiveActivityState>> getAllActivities() async {
    calls.add('getAllActivities');
    if (emptyHydrationCallsRemaining > 0) {
      emptyHydrationCallsRemaining--;
      return {};
    }
    if (hydratedActivities != null) {
      activities.addAll(hydratedActivities!);
      hydratedActivities = null;
    }
    return Map<String, LiveActivityState>.from(activities);
  }

  @override
  Future<List<String>> getAllActivitiesIds() async {
    calls.add('getAllActivitiesIds');
    return activities.keys.toList();
  }

  @override
  Future<String?> createActivity(
    String activityId,
    Map<String, dynamic> data, {
    bool removeWhenAppIsKilled = false,
    Duration? staleIn,
  }) async {
    final id = 'act_${_nextId++}';
    calls.add('createActivity:$id');
    activities[id] = LiveActivityState.active;
    if (injectExtraIdAfterCreate != null) {
      activities[injectExtraIdAfterCreate!] = LiveActivityState.active;
      injectExtraIdAfterCreate = null;
    }
    return id;
  }

  @override
  Future updateActivity(
    String activityId,
    Map<String, dynamic> data, [
    AlertConfig? alertConfig,
  ]) async {
    calls.add('updateActivity:$activityId');
    if (throwOnUpdate) {
      throw Exception('Activity not found');
    }
    if (!activities.containsKey(activityId)) {
      throw Exception('Activity not found');
    }
  }

  @override
  Future endActivity(String activityId) async {
    calls.add('endActivity:$activityId');
    activities.remove(activityId);
  }

  @override
  Future endAllActivities() async {
    calls.add('endAllActivities');
    activities.clear();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late _FakeLiveActivitiesPlatform fakePlatform;
  late LiveActivitiesPlatform originalPlatform;

  const sampleData = <String, dynamic>{
    'caloriesLeft': 1200,
    'targetCalories': 2000,
    'consumedCalories': 800,
    'proteinLeft': 80,
    'carbsLeft': 120,
    'fatLeft': 40,
    'syncDate': '2026-12-08',
  };

  setUp(() {
    originalPlatform = LiveActivitiesPlatform.instance;
    fakePlatform = _FakeLiveActivitiesPlatform();
    LiveActivitiesPlatform.instance = fakePlatform;
    debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
    WidgetSyncService.instance.resetForTest();
    WidgetSyncService.instance.hydrationRetryDelay = Duration.zero;
  });

  tearDown(() {
    LiveActivitiesPlatform.instance = originalPlatform;
    debugDefaultTargetPlatformOverride = null;
    WidgetSyncService.instance.resetForTest();
  });

  test('updates existing active activity in place without creating a duplicate',
      () async {
    fakePlatform.activities['existing_1'] = LiveActivityState.active;

    await WidgetSyncService.instance.syncLiveActivityForTest(
      activityData: sampleData,
      isEnabled: true,
    );

    expect(fakePlatform.activities.keys, ['existing_1']);
    expect(fakePlatform.calls, contains('updateActivity:existing_1'));
    expect(
      fakePlatform.calls.where((c) => c.startsWith('createActivity')),
      isEmpty,
    );
  });

  test('dismisses ended/stale activity before creating a single fresh activity',
      () async {
    fakePlatform.activities['zombie_ended'] = LiveActivityState.ended;

    await WidgetSyncService.instance.syncLiveActivityForTest(
      activityData: sampleData,
      isEnabled: true,
    );

    expect(fakePlatform.activities.length, 1);
    expect(fakePlatform.activities.containsKey('zombie_ended'), isFalse);
    expect(fakePlatform.activities['act_1'], LiveActivityState.active);
    expect(
      fakePlatform.calls.indexOf('endAllActivities'),
      lessThan(fakePlatform.calls.indexOf('createActivity:act_1')),
    );
  });

  test('deduplicates ended + active activities and keeps only the active one',
      () async {
    fakePlatform.activities['zombie_ended'] = LiveActivityState.ended;
    fakePlatform.activities['good_active'] = LiveActivityState.active;
    fakePlatform.activities['dup_active'] = LiveActivityState.active;

    await WidgetSyncService.instance.syncLiveActivityForTest(
      activityData: sampleData,
      isEnabled: true,
    );

    expect(fakePlatform.activities.keys, ['good_active']);
    expect(fakePlatform.calls, contains('endActivity:zombie_ended'));
    expect(fakePlatform.calls, contains('endActivity:dup_active'));
    expect(fakePlatform.calls, contains('updateActivity:good_active'));
    expect(
      fakePlatform.calls.where((c) => c.startsWith('createActivity')),
      isEmpty,
    );
  });

  test('retries cold-start hydration before creating a new activity', () async {
    fakePlatform.emptyHydrationCallsRemaining = 2;
    fakePlatform.hydratedActivities = {
      'persisted_1': LiveActivityState.active,
    };

    await WidgetSyncService.instance.syncLiveActivityForTest(
      activityData: sampleData,
      isEnabled: true,
    );

    expect(fakePlatform.activities.keys, ['persisted_1']);
    expect(fakePlatform.calls, contains('updateActivity:persisted_1'));
    expect(
      fakePlatform.calls.where((c) => c.startsWith('createActivity')),
      isEmpty,
    );
  });

  test('ends all and recreates single activity if updateActivity throws',
      () async {
    fakePlatform.activities['broken_1'] = LiveActivityState.active;
    fakePlatform.throwOnUpdate = true;

    await WidgetSyncService.instance.syncLiveActivityForTest(
      activityData: sampleData,
      isEnabled: true,
    );

    expect(fakePlatform.activities.keys, ['act_1']);
    expect(fakePlatform.calls, contains('endAllActivities'));
    expect(fakePlatform.calls, contains('createActivity:act_1'));
  });

  test('post-create dedupe removes any extra activity that appeared concurrently',
      () async {
    fakePlatform.injectExtraIdAfterCreate = 'late_hydrated_old';

    await WidgetSyncService.instance.syncLiveActivityForTest(
      activityData: sampleData,
      isEnabled: true,
    );

    expect(fakePlatform.activities.keys, ['act_1']);
    expect(fakePlatform.calls, contains('endActivity:late_hydrated_old'));
  });

  test('ends all activities when disabled', () async {
    fakePlatform.activities['active_1'] = LiveActivityState.active;
    fakePlatform.activities['active_2'] = LiveActivityState.active;

    await WidgetSyncService.instance.syncLiveActivityForTest(
      activityData: sampleData,
      isEnabled: false,
    );

    expect(fakePlatform.activities, isEmpty);
    expect(fakePlatform.calls, contains('endAllActivities'));
  });
}
