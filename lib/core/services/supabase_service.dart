import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../constants/supabase_config.dart';

/// Centralized service for interacting with the Supabase Backend.
class SupabaseService {
  static SupabaseClient? _client;

  /// Initializes the Supabase client if valid credentials are present.
  static Future<void> initialize() async {
    if (!SupabaseConfig.isConfigured) {
      debugPrint(
        '⚠️ Supabase is not configured yet. Please update lib/core/constants/supabase_config.dart',
      );
      return;
    }

    try {
      await Supabase.initialize(
        url: SupabaseConfig.supabaseUrl,
        publishableKey: SupabaseConfig.supabaseAnonKey,
        authOptions: const FlutterAuthClientOptions(
          authFlowType: AuthFlowType.pkce,
        ),
      );
      _client = Supabase.instance.client;
      debugPrint('✅ Supabase initialized successfully!');
    } catch (e) {
      debugPrint('❌ Failed to initialize Supabase: $e');
    }
  }

  /// Direct client instance
  static SupabaseClient get client {
    if (_client == null) {
      if (SupabaseConfig.isConfigured) {
        _client = Supabase.instance.client;
      } else {
        throw StateError(
          'Supabase client accessed before credentials configured in SupabaseConfig.',
        );
      }
    }
    return _client!;
  }

  /// Current authenticated user
  static User? get currentUser => _client?.auth.currentUser;

  /// Current user ID
  static String? get currentUserId => _client?.auth.currentUser?.id;

  /// Checks if a user is currently logged in
  static bool get isAuthenticated => _client?.auth.currentUser != null;

  /// Auth state changes stream
  static Stream<AuthState>? get authStateChanges => _client?.auth.onAuthStateChange;
}
