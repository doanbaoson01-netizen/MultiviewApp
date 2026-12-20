import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:multiview_app/Database%20models/user.dart';
import 'package:multiview_app/dio_client.dart';
class UserHandler{
  final String user_Uri="/api/Users";
  final Dio _dio = DioClient().dio;
  Future<List<User>> getUserData() async{
    List<User> data=[];
    try{
      final response= await _dio.get<dynamic>(
        user_Uri,
      );
      if(response.statusCode!>=200 && response.statusCode! <=299){
        final dynamic rawData = response.data;
        final List<dynamic> jsonList = switch (rawData) {
          final String s => jsonDecode(s),
          final List<dynamic> list => list,
          _ => throw FormatException(
            'Unexpected channel response type: ${rawData.runtimeType}',
          ),
        };
        data=jsonList.map((json)=>User.fromJson(json as Map<String,dynamic>)).toList();
      }
    } on DioException catch(e){
      if (e.response != null) {
        print(e.response?.data);
        print(e.response?.headers);
        print(e.response?.requestOptions);
      } else {
        // Something happened in setting up or sending the request that triggered an Error
        print(e.requestOptions);
        print(e.message);
      }
    }
    return data;
  }

  Future<Response<dynamic>>updateUser({required int UserId,required User user}) async{
    //final uri= Uri.parse("$baseUri/$UserId");

    try{
      return await _dio.put<dynamic>(
        user_Uri,data: user.toJson()
      );
    }on DioException catch(e){
      if (e.response != null) {
        print(e.response?.data);
        print(e.response?.headers);
        print(e.response?.requestOptions);
      } else {
        // Something happened in setting up or sending the request that triggered an Error
        print(e.requestOptions);
        print(e.message);
      }
      rethrow;
    }
  }

  Future<Response<dynamic>> addUser({required User user}) async{
    try{
     return await _dio.post<dynamic>(
        user_Uri,
       data: user.toJson()

      );
    }on DioException catch(e){
      if (e.response != null) {
        print(e.response?.data);
        print(e.response?.headers);
        print(e.response?.requestOptions);
      } else {
        // Something happened in setting up or sending the request that triggered an Error
        print(e.requestOptions);
        print(e.message);
      }
      rethrow;
    }
  }

  Future<Response<dynamic>> deleteUser({required int UserId}) async{
    final uri= "$user_Uri/$UserId";
    try{
     return await _dio.delete<dynamic>(
        uri,
      );
    }on DioException catch(e){
      if (e.response != null) {
        print(e.response?.data);
        print(e.response?.headers);
        print(e.response?.requestOptions);
      } else {
        // Something happened in setting up or sending the request that triggered an Error
        print(e.requestOptions);
        print(e.message);
      }
      rethrow;
    }
  }
}