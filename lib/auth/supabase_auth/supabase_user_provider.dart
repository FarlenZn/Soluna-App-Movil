import 'package:rxdart/rxdart.dart';

import '/backend/supabase/supabase.dart';
import '../base_auth_user_provider.dart';

export '../base_auth_user_provider.dart';

class SolunaAppSupabaseUser extends BaseAuthUser {
  SolunaAppSupabaseUser(this.user);
  User? user;
  bool get loggedIn => user != null;

  @override
  AuthUserInfo get authUserInfo => AuthUserInfo(
        uid: user?.id,
        email: user?.email,
        phoneNumber: user?.phone,
      );

  @override
  Future? delete() =>
      throw UnsupportedError('The delete user operation is not yet supported.');

  @override
  Future? updateEmail(String email) async {
    final response =
        await SupaFlow.client.auth.updateUser(UserAttributes(email: email));
    if (response.user != null) {
      user = response.user;
    }
  }

  @override
  Future? updatePassword(String newPassword) async {
    final response = await SupaFlow.client.auth.updateUser(
      UserAttributes(password: newPassword),
    );
    if (response.user != null) {
      user = response.user;
    }
  }

  @override
  Future? sendEmailVerification() => throw UnsupportedError(
      'The send email verification operation is not yet supported.');

  // Throttle state is static because a new user object is created on every
  // auth state change.
  // It also remembers which user it belongs to, so a different user who signs
  // in within the window still gets a refresh right away.
  static DateTime? _lastEmailVerifiedRefresh;
  static String? _lastRefreshUserId;
  static Future<void>? _refreshInFlight;

  @override
  bool get emailVerified {
    // Reloads the user when checking in order to get the most up to date
    // email verified status. Only users with an email can ever become
    // email verified (phone users never do), and refreshes are throttled so
    // frequent reads do not exhaust the auth token rate limit.
    if (loggedIn &&
        (user!.email?.isNotEmpty ?? false) &&
        user!.emailConfirmedAt == null &&
        _refreshInFlight == null) {
      final now = DateTime.now();
      final last = _lastEmailVerifiedRefresh;
      if (last == null ||
          _lastRefreshUserId != user!.id ||
          now.difference(last) > const Duration(seconds: 30)) {
        _lastEmailVerifiedRefresh = now;
        _lastRefreshUserId = user!.id;
        refreshUser().catchError((_) {});
      }
    }
    return user?.emailConfirmedAt != null;
  }

  @override
  Future refreshUser() async {
    // Callers share one running refresh, so refreshes never stack up and
    // every caller still waits for the fresh session.
    await (_refreshInFlight ??= SupaFlow.client.auth
        .refreshSession()
        .whenComplete(() => _refreshInFlight = null));
    user = SupaFlow.client.auth.currentUser;
  }
}

/// Generates a stream of the authenticated user.
/// [SupaFlow.client.auth.onAuthStateChange] does not yield any values until the
/// user is already authenticated. So we add a default null user to the stream,
/// if we need to interact with the [currentUser] before logging in.
Stream<BaseAuthUser> solunaAppSupabaseUserStream() {
  final supabaseAuthStream = SupaFlow.client.auth.onAuthStateChange.debounce(
      (authState) => authState.event == AuthChangeEvent.tokenRefreshed
          ? TimerStream(authState, Duration(seconds: 1))
          : Stream.value(authState));
  return (!loggedIn
          ? Stream<AuthState?>.value(null).concatWith([supabaseAuthStream])
          : supabaseAuthStream)
      .map<BaseAuthUser>(
    (authState) {
      currentUser = SolunaAppSupabaseUser(authState?.session?.user);
      return currentUser!;
    },
  );
}
