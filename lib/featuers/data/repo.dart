import 'model.dart';
import 'service.dart';

class ProfileRepository{
  final ProfileService _service = ProfileService();

  Future<ProfileModel> getProfile(String url) async{
    final data = await _service.fetchProfileData(url);
    return ProfileModel.fromJson(data);
  }

}