import 'package:dio/dio.dart';

class ProfileService{
  final Dio dio = Dio(
    BaseOptions(
      headers: {
        'x-rapidapi-key': 'ae06f0fce8msh9427fb5374c9b88p1a7873jsn38b72883fde3',
        'x-rapidapi-host': 'linkedin-jobs-data-api.p.rapidapi.com'
      },
    ),
  );

  Future<Map<String, dynamic>> fetchProfileData(String url) async{
    final basUrl = 'https://linkedin-jobs-data-api.p.rapidapi.com';
    try{
      final response = await dio.get("$basUrl/profile/detail?username=$url");
      return response.data;
    }catch(e){
      throw Exception("Failed to fetch profile data");
    }
  }
}