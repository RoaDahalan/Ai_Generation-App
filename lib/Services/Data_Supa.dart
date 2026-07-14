import 'package:supabase_flutter/supabase_flutter.dart';

class DatabaseService {
  final SupabaseClient _client = Supabase.instance.client;

  // جلب بيانات البروفايل للمستخدم الحالي
  Future<Map<String, dynamic>?> getUserProfile(String userId) async {
    return await _client
        .from('profiles')
        .select()
        .eq('id', userId)
        .single();
  }

  // تحديث بيانات البروفايل
  Future<void> updateProfile(String userId, Map<String, dynamic> updates) async {
    await _client.from('profiles').update(updates).eq('id', userId);
  }
}