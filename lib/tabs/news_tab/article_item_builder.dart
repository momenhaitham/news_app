import 'package:flutter/material.dart';
import 'package:news_app/models/NewsResponse.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:get_time_ago/get_time_ago.dart';
import 'package:news_app/utils/app_styles.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:news_app/utils/custm_elevated_button.dart';

class ArticleItemBuilder extends StatelessWidget {
  
  Articles PassedArticle;
  
  ArticleItemBuilder(this.PassedArticle);

  @override
  Widget build(BuildContext context) {

    Future<void> _launchUrl() async {
      final uri = Uri.parse(PassedArticle.url ?? "");
      if (!await launchUrl(uri)) {
        throw Exception('Could not launch $uri');
      }
    }

    var convertedTime = DateTime.parse(PassedArticle.publishedAt??"");
    var TimeAgo = DateTime.now().subtract(Duration(minutes: convertedTime.minute));
    var result = GetTimeAgo.parse(TimeAgo);
    var width=MediaQuery.of(context).size.width;
    var height=MediaQuery.of(context).size.height;
    final Uri url = Uri.parse(PassedArticle.url??"");
    return InkWell(
      onTap: (){
        showModalBottomSheet(context: context, builder: (context) {
          return Column(
            children: [
            ClipRRect(child: Image.network(PassedArticle.urlToImage??""),
            borderRadius: BorderRadius.circular(24),
            ),
            SizedBox(height: height*0.03,),
            Text(PassedArticle.description??"",style: AppStyles.bold16black,),
            SizedBox(height: height*0.03,),
            CustmElevatedButton(
              onpressed: ()async{
              final uri = Uri.parse(PassedArticle.url ?? "");
              await launchUrl (uri,mode:LaunchMode.inAppWebView);},
            text: "View full Artivle",
              styleOfChild: AppStyles.bold22white,
              BGcolor: Colors.black,
            ),
          ],);
        },);
      },
      child: Container(
        margin: EdgeInsets.all(5),
        padding: EdgeInsets.all(6),
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(16),
            border: Border.all(width: 2,color: Theme.of(context).secondaryHeaderColor)
        ),
        child: Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: CachedNetworkImage(
                imageUrl: PassedArticle.urlToImage??"",
                placeholder: (context, url) => CircularProgressIndicator(color: Colors.grey,),
                errorWidget: (context, url, error) => Icon(Icons.error),
              ),
            ),
            SizedBox(height: height*0.01,),
            Text(PassedArticle.title??"",style: Theme.of(context).textTheme.headlineMedium,),
            SizedBox(height: height*0.01,),
            Row(
              children: [
                Expanded(child: Text(" by : ${PassedArticle.author??"N/A"}",style: TextStyle(fontSize: 13,color: Colors.grey),)),
                Spacer(),
                Text("${result??"N/A"}",style: TextStyle(fontSize: 13,color: Colors.grey),),
              ],
            ),
            SizedBox(height: height*0.01,),
          ],
        ),
      ),
    );
  }




}
