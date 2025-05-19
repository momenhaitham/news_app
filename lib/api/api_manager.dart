import 'dart:convert';

import 'package:http/http.dart' as http;
import 'package:news_app/api/api_constants.dart';
import 'package:news_app/api/end_points.dart';
import 'package:news_app/models/NewsResponse.dart';
import 'package:news_app/models/SourceResponse.dart';

class apiManager{

 static Future<SourceResponse?> getSources(String id)async
 {
   try{
     Uri url = Uri.https(apiConstants.serverName,
         endPoint.headlines_sources,
         {
           'apiKey': "67cc57d69abe4caaaac17cfe89030a46",
           'category': id,
         }
     );
     var response=await http.get(url);
     var json = jsonDecode(response.body);
     return SourceResponse.fromJson(json);
   }catch(e)
   {
     throw e ;
   }

 }

 static Future<NewsResponse?> getNewsSourcesById(String id,String currentLocal,{String? Search})async
 {
   try{
     Uri url =Search==null? Uri.https(apiConstants.serverName,endPoint.news_sources,{
       'apiKey': "67cc57d69abe4caaaac17cfe89030a46",
       'sources': id,
       'language':currentLocal
     }):
     Uri.https(apiConstants.serverName,endPoint.news_sources,{
       'apiKey': "67cc57d69abe4caaaac17cfe89030a46",
       'sources': id,
       'q': Search,
       'language':currentLocal
     });
     var response= await http.get(url);
     var json= jsonDecode(response.body);
     return NewsResponse.fromJson(json);
   }catch(e){
     throw e;
   }

 }

}