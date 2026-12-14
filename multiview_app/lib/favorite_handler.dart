

import 'dart:convert';

import 'package:multiview_app/Database%20models/favorite.dart';
import 'package:http/http.dart' as http;
class FavoriteHandler {
  final baseUri="https://localhost:7125/api/favorites";
  
  Future<List<Favorite>> getFavorite() async{
    List<Favorite> data=[];
    final uri=Uri.parse(baseUri);
    try{
      final response= await http.get(
          uri,
          headers: <String,String>{
            'Content-type':'application/json; charset=UTF-8'
          }
      );
      if(response.statusCode>=200 && response.statusCode <=299) {
        final List<dynamic> jsonData = json.decode(response.body);
        data=jsonData.map((json)=>Favorite.fromJson(json)).toList();
      }
    }catch(e){

    }
    return data;
  }

  Future<http.Response> addFavorite({required Favorite channel}) async{
    final uri= Uri.parse(baseUri);
    late http.Response response;
    try{
      response = await http.post(
          uri,
          headers: <String,String>{
            'Content-type':'application/json; charset=UTF-8'
          },
          body: json.encode(channel)
      );
    }catch(e){
      return response;
    }
    return response;
  }

  Future<http.Response> updateFavorite({required int FavoriteID,required Favorite favorite}) async{
    final uri= Uri.parse("$baseUri/$FavoriteID");
    late http.Response response;

    try{
      response= await http.put(
        uri,
        headers: <String,String>{
          'Content-type':'application/json; charset=UTF-8'
        },
        body: json.encode(favorite),
      );
    }catch(e){
      return response;
    }
    return response;
  }


  Future<http.Response> deleteFavorite({required int FavoriteId}) async{
    final uri= Uri.parse("$baseUri/$FavoriteId");
    late http.Response response;
    try{
      response= await http.delete(
        uri,
        headers: <String,String>{
          'Content-type':'application/json; charset=UTF-8'
        },
      );
    }catch(e){
      return response;
    }
    return response;
  }
}