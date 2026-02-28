import 'package:supabase_flutter/supabase_flutter.dart';

/// Centralizes Supabase connection details.
/// Per @clean-code: Single Responsibility — only config, no business logic.
class SupabaseConfig {
  SupabaseConfig._();

  static const String _supabaseUrl = 'https://zmsvoffzseskrhpetsnd.supabase.co';
  static const String _supabaseAnonKey =
      'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Inptc3ZvZmZ6c2Vza3JocGV0c25kIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NzE4NTAwODEsImV4cCI6MjA4NzQyNjA4MX0.0rPtkJb_wcJOjjq9A9YIVk6_ErHPPqXkoII66vMaQxk';

  /// Initialize Supabase — call once in main().
  static Future<void> initialize() async {
    await Supabase.initialize(
      url: _supabaseUrl,
      anonKey: _supabaseAnonKey,
    );
  }

  /// Shorthand accessor for the Supabase client.
  static SupabaseClient get client => Supabase.instance.client;
}
