import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../../features/auth/data/firebase_auth_repository.dart';
import '../../features/auth/domain/auth_models.dart';
import '../../features/auth/domain/auth_repository.dart';
import '../../features/scheduling/domain/schedule_models.dart';
import '../audio/voice_audio_service.dart';
import '../config/platform_capabilities.dart';
import '../database/app_database.dart';
import '../database/daos/dosepal_clinical_dao.dart';
import '../database/daos/dosepal_dao.dart';
import '../firebase/firebase_bootstrap.dart';
import '../network/connectivity_service.dart';
import '../notifications/push_notification_service.dart';
import '../notifications/reminder_notification_service.dart';
import '../security/app_lock_service.dart';
import '../security/app_logger.dart';
import '../security/secure_storage_service.dart';
import '../services/device_identity_service.dart';
import '../sync/sync_engine.dart';

// -----------------------------------------------------------------------------
// Core Infrastructure Providers
// -----------------------------------------------------------------------------

final firebaseBootstrapStateProvider = Provider<FirebaseBootstrapState>((ref) {
  return const FirebaseBootstrapState(
    phase: FirebaseBootstrapPhase.notConfigured,
    message:
        'Firebase configuration has not been supplied yet. Run '
        '`flutterfire configure` to enable cloud auth and sync.',
  );
});

final platformCapabilitiesProvider = Provider<PlatformCapabilities>((ref) {
  return PlatformCapabilities.current();
});

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(db.close);
  return db;
});

final dosePalDaoProvider = Provider<DosePalDao>((ref) {
  return DosePalDao(ref.watch(appDatabaseProvider));
});

final clinicalDaoProvider = Provider<DosePalClinicalDao>((ref) {
  return DosePalClinicalDao(
    ref.watch(appDatabaseProvider),
    ref.watch(dosePalDaoProvider),
  );
});

final deviceIdentityServiceProvider = Provider<DeviceIdentityService>((ref) {
  return DeviceIdentityService(ref.watch(secureStorageProvider));
});

final voiceAudioServiceProvider = Provider<VoiceAudioService>((ref) {
  final bootstrap = ref.watch(firebaseBootstrapStateProvider);
  final service = VoiceAudioService(
    storage: bootstrap.isReady ? FirebaseStorage.instance : null,
  );
  ref.onDispose(service.dispose);
  return service;
});

final reminderNotificationServiceProvider =
    Provider<ReminderNotificationService>((ref) {
  return ReminderNotificationService();
});

final pushNotificationServiceProvider =
    Provider<PushNotificationService>((ref) {
  final bootstrap = ref.watch(firebaseBootstrapStateProvider);
  final service = PushNotificationService(
    messaging: bootstrap.isReady ? FirebaseMessaging.instance : null,
    firestore: bootstrap.isReady ? FirebaseFirestore.instance : null,
  );
  ref.onDispose(() => unawaited(service.dispose()));
  return service;
});

/// Holds a deep-link route (e.g. `/voice-call/<id>?action=answer`) received
/// while the app was closed, locked, or still hydrating auth state.
class PendingReminderRouteController extends Notifier<String?> {
  @override
  String? build() => null;

  void setPending(String route) => state = route;
  void clear() => state = null;
}

final pendingReminderRouteProvider =
    NotifierProvider<PendingReminderRouteController, String?>(
  PendingReminderRouteController.new,
);

Future<void>? _rescheduleInFlight;
bool _rescheduleQueued = false;

/// Refreshes the native OS 72-hour rolling window of scheduled VoiceCall™
/// alarms so closed apps keep ringing every day without needing to be reopened.
/// Serializes overlapping triggers while ensuring the latest edit always runs.
Future<void> rescheduleAllUpcomingReminders(WidgetRef ref) async {
  if (_rescheduleInFlight != null) {
    _rescheduleQueued = true;
    await _rescheduleInFlight;
    return;
  }
  Future<void> run() async {
    do {
      _rescheduleQueued = false;
      await _performRescheduleAllUpcomingReminders(ref);
    } while (_rescheduleQueued);
  }

  final future = run();
  _rescheduleInFlight = future;
  try {
    await future;
  } finally {
    if (identical(_rescheduleInFlight, future)) {
      _rescheduleInFlight = null;
    }
  }
}

Future<void> _performRescheduleAllUpcomingReminders(WidgetRef ref) async {
  if (!ref.context.mounted) return;
  final user = ref.read(sessionProvider).user;
  if (user == null || kIsWeb) return;
  final clinicalDao = ref.read(clinicalDaoProvider);
  final configs = await clinicalDao.getScheduleConfigs(user.uid);
  if (!ref.context.mounted) return;
  final pendingRetries = await clinicalDao.getPendingRetryReminders(user.uid);
  if (!ref.context.mounted) return;
  final settings = await ref.read(dosePalDaoProvider).getSettings(user.uid);
  if (!ref.context.mounted) return;
  final globalVoiceCallsOn = settings?.voiceCallEnabled ?? true;
  await ref.read(reminderNotificationServiceProvider).rescheduleUpcomingWindow(
        configs: globalVoiceCallsOn ? configs : const [],
        privacyMode: settings?.privacyMode ?? true,
        allowRetry: settings?.retryNotificationEnabled ?? true,
        pendingRetries: globalVoiceCallsOn ? pendingRetries : const [],
      );
}

final secureStorageProvider = Provider<SecureStorageService>((ref) {
  return FlutterSecureStorageService();
});

final appLockServiceProvider = Provider<AppLockService>((ref) {
  return AppLockService(
    storage: ref.watch(secureStorageProvider),
    capabilities: ref.watch(platformCapabilitiesProvider),
  );
});

final connectivityServiceProvider = Provider<ConnectivityService>((ref) {
  return ConnectivityService();
});

final isOnlineProvider = StreamProvider<bool>((ref) {
  return ref.watch(connectivityServiceProvider).watchIsOnline();
});

final authRepositoryProvider = Provider<AuthRepository?>((ref) {
  final bootstrap = ref.watch(firebaseBootstrapStateProvider);
  if (!bootstrap.isReady) return null;
  return FirebaseAuthRepository(
    capabilities: ref.watch(platformCapabilitiesProvider),
  );
});

final syncEngineProvider = Provider<SyncEngine>((ref) {
  final bootstrap = ref.watch(firebaseBootstrapStateProvider);
  return SyncEngine(
    dao: ref.watch(dosePalDaoProvider),
    firestore: bootstrap.isReady ? FirebaseFirestore.instance : null,
  );
});

// -----------------------------------------------------------------------------
// Intro Tour State (first-launch 3D visual showcase)
// -----------------------------------------------------------------------------

class IntroSeenController extends Notifier<bool?> {
  @override
  bool? build() {
    Future.microtask(_load);
    return null;
  }

  Future<void> _load() async {
    final raw = await ref
        .read(secureStorageProvider)
        .read(SecureStorageKeys.introSeen);
    state = raw == 'true';
  }

  Future<void> markSeen() async {
    await ref
        .read(secureStorageProvider)
        .write(SecureStorageKeys.introSeen, 'true');
    state = true;
  }
}

final introSeenProvider =
    NotifierProvider<IntroSeenController, bool?>(IntroSeenController.new);

// -----------------------------------------------------------------------------
// Session State (Firebase Auth OR Honest Local Offline Profile)
// -----------------------------------------------------------------------------

@immutable
class SessionState {
  const SessionState({
    required this.isInitialized,
    this.user,
    this.error,
  });

  final bool isInitialized;
  final AuthUser? user;
  final String? error;

  bool get isSignedIn => user != null;

  SessionState copyWith({
    bool? isInitialized,
    AuthUser? user,
    bool clearUser = false,
    String? error,
    bool clearError = false,
  }) {
    return SessionState(
      isInitialized: isInitialized ?? this.isInitialized,
      user: clearUser ? null : (user ?? this.user),
      error: clearError ? null : (error ?? this.error),
    );
  }
}

class SessionController extends Notifier<SessionState> {
  StreamSubscription<AuthUser?>? _authSub;

  @override
  SessionState build() {
    ref.onDispose(() => _authSub?.cancel());
    Future.microtask(_bootstrapSession);
    return const SessionState(isInitialized: false);
  }

  Future<void> _bootstrapSession() async {
    final repo = ref.read(authRepositoryProvider);
    final storage = ref.read(secureStorageProvider);

    if (repo != null) {
      final current = repo.currentUser;
      if (current != null) {
        state = SessionState(isInitialized: true, user: current);
      }
      _authSub = repo.watchAuthState().listen(
        (user) {
          if (user != null) {
            state = SessionState(isInitialized: true, user: user);
          } else if (state.user?.isLocalOnly != true) {
            state = const SessionState(isInitialized: true);
          }
        },
        onError: (Object e) {
          AppLogger.warning('SessionController', 'Auth stream error', e);
        },
      );
      if (current != null) return;
    }

    // Check whether the user explicitly opted into a Local Offline Profile.
    final mode = await storage.read(SecureStorageKeys.sessionMode);
    final localUid = await storage.read(SecureStorageKeys.localProfileId);
    if (mode == 'local_offline' && localUid != null && localUid.isNotEmpty) {
      final profile = await ref.read(dosePalDaoProvider).getProfile(localUid);
      state = SessionState(
        isInitialized: true,
        user: AuthUser(
          uid: localUid,
          mode: AuthSessionMode.localOffline,
          displayName: profile?.fullName,
          email: profile?.email,
          emailVerified: false,
        ),
      );
      return;
    }

    state = const SessionState(isInitialized: true);
  }

  Future<void> startLocalOfflineWorkspace() async {
    final storage = ref.read(secureStorageProvider);
    var localUid = await storage.read(SecureStorageKeys.localProfileId);
    if (localUid == null || localUid.isEmpty) {
      localUid = 'local_${const Uuid().v4()}';
      await storage.write(SecureStorageKeys.localProfileId, localUid);
    }
    await storage.write(SecureStorageKeys.sessionMode, 'local_offline');

    final dao = ref.read(dosePalDaoProvider);
    final profile = await dao.getProfile(localUid);
    await dao.recordAuditEvent(
      uid: localUid,
      category: 'session',
      action: 'local_offline_session_started',
      detail: 'User opted into local-only offline storage (cloud not active).',
      enqueueSync: false,
    );

    state = SessionState(
      isInitialized: true,
      user: AuthUser(
        uid: localUid,
        mode: AuthSessionMode.localOffline,
        displayName: profile?.fullName,
        email: profile?.email,
        emailVerified: false,
      ),
    );
  }

  void setCloudUser(AuthUser user) {
    state = SessionState(isInitialized: true, user: user);
  }

  Future<void> refreshCloudUser() async {
    final repo = ref.read(authRepositoryProvider);
    if (repo == null || state.user?.isCloudAuthenticated != true) return;
    final refreshed = await repo.reloadCurrentUser();
    if (refreshed != null) {
      state = SessionState(isInitialized: true, user: refreshed);
    }
  }

  Future<void> signOut() async {
    final user = state.user;
    final storage = ref.read(secureStorageProvider);
    final repo = ref.read(authRepositoryProvider);

    if (user != null) {
      await ref.read(dosePalDaoProvider).recordAuditEvent(
            uid: user.uid,
            category: 'session',
            action: 'signed_out',
            enqueueSync: user.isCloudAuthenticated,
          );
    }

    if (user?.isCloudAuthenticated == true && repo != null) {
      await repo.signOut();
    } else {
      await storage.delete(SecureStorageKeys.sessionMode);
    }

    ref.read(appLockStateProvider.notifier).markUnlockedOnSignOut();
    state = const SessionState(isInitialized: true);
  }

  Future<void> deleteAccountAndPurgeLocal({String? currentPassword}) async {
    final user = state.user;
    if (user == null) return;
    final dao = ref.read(dosePalDaoProvider);
    final storage = ref.read(secureStorageProvider);
    final repo = ref.read(authRepositoryProvider);

    if (user.isCloudAuthenticated && repo != null) {
      // 1. Re-authenticate first when a password is supplied so a wrong
      // password never wipes cloud records prematurely.
      if (currentPassword != null && currentPassword.isNotEmpty) {
        await repo.reauthenticate(currentPassword: currentPassword);
      }
      // 2. Delete mutable Firestore user docs while auth token is still valid.
      // (Immutable auditLogs require the `deleteUserAccountData` Cloud Function.)
      await ref.read(syncEngineProvider).deleteMutableUserData(user.uid);
      // 3. Delete Firebase Authentication account.
      await repo.deleteAccount(currentPassword: currentPassword);
    }

    await dao.purgeUserLocalData(user.uid);
    await storage.deleteAll();
    ref.read(appLockStateProvider.notifier).markUnlockedOnSignOut();
    state = const SessionState(isInitialized: true);
  }
}

final sessionProvider =
    NotifierProvider<SessionController, SessionState>(SessionController.new);

// -----------------------------------------------------------------------------
// App Lock State
// -----------------------------------------------------------------------------

@immutable
class AppLockState {
  const AppLockState({
    required this.isInitialized,
    required this.isLockEnabled,
    required this.isLocked,
  });

  final bool isInitialized;
  final bool isLockEnabled;
  final bool isLocked;
}

class AppLockController extends Notifier<AppLockState> {
  @override
  AppLockState build() {
    Future.microtask(_load);
    return const AppLockState(
      isInitialized: false,
      isLockEnabled: false,
      isLocked: false,
    );
  }

  Future<void> _load() async {
    final configured = await ref.read(appLockServiceProvider).isLockConfigured();
    state = AppLockState(
      isInitialized: true,
      isLockEnabled: configured,
      isLocked: configured,
    );
  }

  Future<void> refreshConfiguration() async {
    final configured = await ref.read(appLockServiceProvider).isLockConfigured();
    state = AppLockState(
      isInitialized: true,
      isLockEnabled: configured,
      isLocked: configured ? state.isLocked : false,
    );
  }

  void lockIfEnabled() {
    if (state.isLockEnabled && !state.isLocked) {
      state = AppLockState(
        isInitialized: true,
        isLockEnabled: true,
        isLocked: true,
      );
    }
  }

  void unlock() {
    state = AppLockState(
      isInitialized: true,
      isLockEnabled: state.isLockEnabled,
      isLocked: false,
    );
  }

  void markUnlockedOnSignOut() {
    state = const AppLockState(
      isInitialized: true,
      isLockEnabled: false,
      isLocked: false,
    );
  }
}

final appLockStateProvider =
    NotifierProvider<AppLockController, AppLockState>(AppLockController.new);

// -----------------------------------------------------------------------------
// Active Profile, Settings, Health, Caregivers & Dashboard Streams
// -----------------------------------------------------------------------------

final activeProfileProvider = StreamProvider<UserProfile?>((ref) {
  final user = ref.watch(sessionProvider).user;
  if (user == null) return Stream.value(null);
  return ref.watch(dosePalDaoProvider).watchProfile(user.uid);
});

final activeSettingsProvider = StreamProvider<UserSetting?>((ref) {
  final user = ref.watch(sessionProvider).user;
  if (user == null) return Stream.value(null);
  return ref.watch(dosePalDaoProvider).watchSettings(user.uid);
});

final healthConditionsProvider = StreamProvider<List<HealthCondition>>((ref) {
  final user = ref.watch(sessionProvider).user;
  if (user == null) return Stream.value(const []);
  return ref.watch(dosePalDaoProvider).watchHealthConditions(user.uid);
});

final allergiesProvider = StreamProvider<List<Allergy>>((ref) {
  final user = ref.watch(sessionProvider).user;
  if (user == null) return Stream.value(const []);
  return ref.watch(dosePalDaoProvider).watchAllergies(user.uid);
});

final caregiversProvider = StreamProvider<List<CaregiverAccessData>>((ref) {
  final user = ref.watch(sessionProvider).user;
  if (user == null) return Stream.value(const []);
  return ref.watch(dosePalDaoProvider).watchCaregivers(user.uid);
});

final auditLogsProvider = StreamProvider<List<AuditLog>>((ref) {
  final user = ref.watch(sessionProvider).user;
  if (user == null) return Stream.value(const []);
  return ref.watch(dosePalDaoProvider).watchAuditLogs(user.uid);
});

final pendingSyncCountProvider = StreamProvider<int>((ref) {
  final user = ref.watch(sessionProvider).user;
  if (user == null) return Stream.value(0);
  return ref.watch(dosePalDaoProvider).watchPendingSyncCount(user.uid);
});

final dashboardSnapshotProvider = StreamProvider<DashboardSnapshot>((ref) {
  final user = ref.watch(sessionProvider).user;
  if (user == null) return Stream.value(DashboardSnapshot.empty);
  return ref.watch(dosePalDaoProvider).watchDashboardSnapshot(user.uid);
});

final medicationsProvider = StreamProvider<List<Medication>>((ref) {
  final user = ref.watch(sessionProvider).user;
  if (user == null) return Stream.value(const []);
  return ref.watch(clinicalDaoProvider).watchMedications(user.uid);
});

final schedulesProvider = StreamProvider<List<ReminderSchedule>>((ref) {
  final user = ref.watch(sessionProvider).user;
  if (user == null) return Stream.value(const []);
  return ref.watch(clinicalDaoProvider).watchSchedules(user.uid);
});

final scheduleConfigsProvider =
    FutureProvider<List<MedicationScheduleConfig>>((ref) async {
  final user = ref.watch(sessionProvider).user;
  if (user == null) return const [];
  // Re-evaluate whenever medications or schedules change.
  ref.watch(medicationsProvider);
  ref.watch(schedulesProvider);
  return ref.watch(clinicalDaoProvider).getScheduleConfigs(user.uid);
});

final voiceRemindersProvider = StreamProvider<List<VoiceReminder>>((ref) {
  final user = ref.watch(sessionProvider).user;
  if (user == null) return Stream.value(const []);
  return ref.watch(clinicalDaoProvider).watchVoiceReminders(user.uid);
});

final doseLogsProvider = StreamProvider<List<DoseLog>>((ref) {
  final user = ref.watch(sessionProvider).user;
  if (user == null) return Stream.value(const []);
  return ref.watch(clinicalDaoProvider).watchDoseLogs(user.uid);
});

final inventoryProvider = StreamProvider<List<MedicationInventoryData>>((ref) {
  final user = ref.watch(sessionProvider).user;
  if (user == null) return Stream.value(const []);
  return ref.watch(clinicalDaoProvider).watchInventory(user.uid);
});

final refillEventsProvider = StreamProvider<List<RefillEvent>>((ref) {
  final user = ref.watch(sessionProvider).user;
  if (user == null) return Stream.value(const []);
  return ref.watch(clinicalDaoProvider).watchRefillEvents(user.uid);
});

final vitalsProvider = StreamProvider<List<VitalRecord>>((ref) {
  final user = ref.watch(sessionProvider).user;
  if (user == null) return Stream.value(const []);
  return ref.watch(clinicalDaoProvider).watchVitals(user.uid);
});

final appNotificationsProvider = StreamProvider<List<AppNotification>>((ref) {
  final user = ref.watch(sessionProvider).user;
  if (user == null) return Stream.value(const []);
  return ref.watch(clinicalDaoProvider).watchNotifications(user.uid);
});

final unreadNotificationsCountProvider = StreamProvider<int>((ref) {
  final user = ref.watch(sessionProvider).user;
  if (user == null) return Stream.value(0);
  return ref.watch(clinicalDaoProvider).watchUnreadNotificationsCount(user.uid);
});

/// Global runtime configuration controlled from the DosePal Admin Console.
final remoteAppConfigProvider = StreamProvider<RemoteAppConfig?>((ref) {
  final user = ref.watch(sessionProvider).user;
  final bootstrap = ref.watch(firebaseBootstrapStateProvider);
  if (user == null || !user.isCloudAuthenticated || !bootstrap.isReady) {
    return Stream.value(null);
  }
  return ref.watch(syncEngineProvider).watchAppConfig();
});

/// Active system-wide announcements published from the DosePal Admin Console.
final systemAnnouncementsProvider =
    StreamProvider<List<SystemAnnouncement>>((ref) {
  final user = ref.watch(sessionProvider).user;
  final bootstrap = ref.watch(firebaseBootstrapStateProvider);
  if (user == null || !user.isCloudAuthenticated || !bootstrap.isReady) {
    return Stream.value(const []);
  }
  return ref.watch(syncEngineProvider).watchActiveAnnouncements();
});

final themeModeProvider = Provider<ThemeMode>((ref) {
  final settings = ref.watch(activeSettingsProvider).asData?.value;
  switch (settings?.themeMode) {
    case 'light':
      return ThemeMode.light;
    case 'dark':
      return ThemeMode.dark;
    default:
      return ThemeMode.system;
  }
});

// -----------------------------------------------------------------------------
// Sync Status Controller
// -----------------------------------------------------------------------------

class SyncStatusController extends Notifier<SyncStatus> {
  Timer? _autoFlushTimer;

  @override
  SyncStatus build() {
    ref.onDispose(() => _autoFlushTimer?.cancel());

    ref.listen<AsyncValue<bool>>(isOnlineProvider, (_, next) {
      if (next.asData?.value == true) {
        unawaited(syncNow(pullRemote: true));
      } else if (next.asData?.value == false && !kIsWeb) {
        state = state.copyWith(phase: SyncPhase.offline);
      }
    });

    // Auto-flush whenever any DAO enqueues outbound mutations (debounced so
    // multi-row saves like onboarding batch cleanly into one sync pass).
    ref.listen<AsyncValue<int>>(pendingSyncCountProvider, (_, next) {
      final count = next.asData?.value ?? 0;
      if (count <= 0) return;
      _autoFlushTimer?.cancel();
      _autoFlushTimer = Timer(const Duration(milliseconds: 600), () {
        unawaited(syncNow(pullRemote: false));
      });
    });

    final user = ref.watch(sessionProvider).user;
    final bootstrap = ref.watch(firebaseBootstrapStateProvider);
    if (user == null || user.isLocalOnly || !bootstrap.isReady) {
      return const SyncStatus(phase: SyncPhase.localOnly);
    }

    // Hydrate from Firestore and flush pending local edits on session start.
    Future.microtask(() => syncNow(pullRemote: true));
    return const SyncStatus(phase: SyncPhase.idle);
  }

  Future<void> syncNow({bool pullRemote = true}) async {
    final user = ref.read(sessionProvider).user;
    if (user == null) return;
    final bootstrap = ref.read(firebaseBootstrapStateProvider);
    final connectivityOnline = ref.read(isOnlineProvider).asData?.value;
    // On Web, connectivity_plus can report transient false negatives; attempt
    // sync directly and let Firestore surface real network errors with backoff.
    final isOnline = kIsWeb ? true : (connectivityOnline ?? true);

    if (!bootstrap.isReady || user.isLocalOnly) {
      state = SyncStatus(
        phase: SyncPhase.localOnly,
        lastSyncedAt: state.lastSyncedAt,
      );
      return;
    }

    state = state.copyWith(phase: SyncPhase.syncing, clearError: true);
    final engine = ref.read(syncEngineProvider);
    final next = await engine.flush(
      uid: user.uid,
      isOnline: isOnline,
      isCloudEnabled: bootstrap.isReady && user.isCloudAuthenticated,
    );
    if (pullRemote && isOnline && next.phase != SyncPhase.offline) {
      await engine.pullRemoteData(
        uid: user.uid,
        clinicalDao: ref.read(clinicalDaoProvider),
      );
    }
    state = next;
  }
}

final syncStatusProvider =
    NotifierProvider<SyncStatusController, SyncStatus>(
  SyncStatusController.new,
);
