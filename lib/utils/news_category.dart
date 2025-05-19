import 'package:flutter/material.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/models/NewsResponse.dart';
import 'package:news_app/models/SourceResponse.dart';
import 'package:news_app/utils/app_styles.dart';
import 'package:provider/provider.dart';

import '../app_provider/provider.dart';
import '../tabs/news_tab/article_item_builder.dart';

class NewsCategory extends StatefulWidget {

  Source passedSource;
  String? Search;

  NewsCategory(this.passedSource,{this.Search});

  @override
  State<NewsCategory> createState() => _NewsCategoryState();
}

class _NewsCategoryState extends State<NewsCategory> {
  @override
  Widget build(BuildContext context) {
    var width=MediaQuery.of(context).size.width;
    var height=MediaQuery.of(context).size.height;
    var providor= Provider.of<AppProvider>(context);
    return FutureBuilder<NewsResponse?>(future: apiManager.getNewsSourcesById(widget.passedSource.id??"",providor.CurrentLocal!,Search:widget.Search),
        builder: (context, snapshot) {
          if(snapshot.connectionState==ConnectionState.waiting)
          {
            return Column(
              children: [
                Center(child: CircularProgressIndicator(),),
              ],
            );
          }else if(snapshot.hasError)
          {
            return Column(
              children: [
                Text("some thing went wrong !"),
                ElevatedButton(onPressed: (){apiManager.getNewsSourcesById(widget.passedSource.id??"",providor.CurrentLocal!);
                  setState(() {});
                  },
                    child: Text("try again !"))
              ],
            );
          }
          if(snapshot.data?.status!="ok")
          {
            return Column(
              children: [
                Text(snapshot.data!.message!),
                ElevatedButton(onPressed: (){apiManager.getNewsSourcesById(widget.passedSource.id??"",providor.CurrentLocal!);
                setState(() {});
                },
                    child: Text("try again !"))
              ],
            );
          }

          var newsList =snapshot.data?.articles??[];
          return ListView.builder(itemBuilder: (context, index) {
            return ArticleItemBuilder(newsList[index]);
          },
              itemCount: newsList.length,
              padding: EdgeInsets.only(top: height*0.02),
          );

        },);
  }
}
