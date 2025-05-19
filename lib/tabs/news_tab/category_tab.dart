import 'package:flutter/material.dart';
import 'package:news_app/api/api_manager.dart';
import 'package:news_app/models/SourceResponse.dart';
import 'package:news_app/tabs/news_tab/sources_tabs_builder.dart';
import 'package:news_app/utils/app_styles.dart';
import 'package:news_app/utils/custm_text_form_field.dart';
import 'package:provider/provider.dart';

import '../../app_provider/provider.dart';
import 'category_tab_builder.dart';

class CategoryTab extends StatefulWidget {

  static String routeName = "catDet";

  @override
  State<CategoryTab> createState() => _CategoryTabState();
}

class _CategoryTabState extends State<CategoryTab> {
  int selectedIndex=0;
  bool inSearchMod=false;
  String? SearchBytitle;
  @override
  Widget build(BuildContext context) {
    var width=MediaQuery.of(context).size.width;
    var height=MediaQuery.of(context).size.height;
    var providor= Provider.of<AppProvider>(context);
    var passedCatFragment = ModalRoute.of(context)?.settings.arguments as String;
    return Scaffold(
      appBar: AppBar(
        actions: [
          Visibility(
            visible: inSearchMod==true,
              child: SizedBox(width:width*0.75,child: SearchBar(
                onChanged: (text){
                  SearchBytitle=text;
                  setState(() {});
                },
              ))),
          IconButton(onPressed: (){
            if(inSearchMod==false)
            {
              inSearchMod=true;
              setState(() {

              });
            }
            else
            {
              inSearchMod=false;
              SearchBytitle=null;
              setState(() {

              });
            }
          }, icon: Icon(inSearchMod==false?Icons.search:Icons.close,color:Theme.of(context).secondaryHeaderColor,))
        ],
        backgroundColor: Theme.of(context).primaryColor,
        iconTheme: IconThemeData(color: Theme.of(context).secondaryHeaderColor),
        title: Row(children: [
          inSearchMod==false?Text("News",style: Theme.of(context).textTheme.headlineLarge,):
          Text("")
          ,
          Spacer(),

        ],
        ),
      ),
      body: Column(
        children: [
          FutureBuilder<SourceResponse?>(future: apiManager.getSources(passedCatFragment),
              builder: (context, snapshot) {
                if(snapshot.connectionState==ConnectionState.waiting)
                  {
                    return Center(child: CircularProgressIndicator(),);
                  }else if(snapshot.hasError)
                  {
                      return Column(
                        children: [
                          Text("some thing went wrong !"),
                        ],
                      );
                  }
                if(snapshot.data?.status!="ok")
                  {
                    return Column(
                      children: [
                        Text("some thing went wrong !",style: AppStyles.bold22black,)
                      ],
                    );
                  }

                var sources = snapshot.data?.sources;
                List<String> sourcesNames=sources!.map((toElement)=> toElement.name!).toList();
                return  Column(
                  children: [
                    CategoryTabBuilder(sourcesNames,selectedIndex,sources,Search: SearchBytitle,),
                  ],
                );
              },),
        ],
      ),
    );
  }
}
