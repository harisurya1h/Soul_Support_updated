import '../models/user_profile.dart';
import 'mock_api.dart';

class ProfileService {
  static Future<UserProfile> loadProfile() async {
    final data = {
      'firstName': 'Adi',
      'middleName': null,
      'lastName': 'Demo',
      'email': 'adi@example.com',
      'phone': null,
      'age': 28,
      'gender': 'Male',
    };

    final res = await MockApi.get<Map<String, dynamic>>('/profile', result: data);
    return UserProfile.fromJson(Map<String, dynamic>.from(res));
  }

  static Future<bool> saveProfile(UserProfile profile) async {
    await MockApi.post('/profile', profile.toJson(), result: true);
    return true;
  }
}
