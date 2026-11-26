/// Configuration for Supabase Backend Connection.
///
/// Replace [supabaseUrl] and [supabaseAnonKey] with your project credentials
/// from the Supabase Dashboard: Project Settings -> API.
class SupabaseConfig {
  SupabaseConfig._();

  /// Your Supabase Project URL
  static const String supabaseUrl = String.fromEnvironment(
    'SUPABASE_URL',
    defaultValue: 'https://ayrwaktmddxydxymkwlj.supabase.co',
  );

  /// Your Supabase Anonymous Public Key
  static const String supabaseAnonKey = String.fromEnvironment(
    'SUPABASE_ANON_KEY',
    defaultValue: 'sb_publishable_jGYzTK1bUQSnj17XKdYzsg_JcxiShWo',
  );

  // Storage Bucket Names
  static const String documentsBucket = 'documents';
  static const String voiceRecordingsBucket = 'voice_recordings';
  static const String avatarsBucket = 'avatars';

  // Edge Function Names
  static const String geminiFunctionName = 'gemini-ai';

  /// Returns true if valid credentials have been configured
  static bool get isConfigured =>
      supabaseUrl != 'YOUR_SUPABASE_URL_HERE' &&
      supabaseAnonKey != 'YOUR_SUPABASE_ANON_KEY_HERE' &&
      supabaseUrl.isNotEmpty &&
      supabaseAnonKey.isNotEmpty;
}
