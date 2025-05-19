import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:news_app/tabs/news_tab/category_tab.dart';
import 'package:news_app/tabs/home_tab_aka_cat_fragments/drawer_builder.dart';
import 'package:news_app/utils/app_bgs.dart';
import 'package:provider/provider.dart';

import '../../app_provider/provider.dart';
import '../../models/category_fragments_model.dart';

class CategortFragments extends StatefulWidget {
  static String routeName = "catfrag";

  @override
  State<CategortFragments> createState() => _CategortFragmentsState();
}

class _CategortFragmentsState extends State<CategortFragments> {
  /*
  business entertainment general health science sports technology
   */
  List<CategoryFragsModel> CatsModels=[
    CategoryFragsModel("general", "General", AppBGs.GeneralBG),
    CategoryFragsModel("business", "Business", AppBGs.businessBG),
    CategoryFragsModel("entertainment", "Entertainment", AppBGs.enterBG),
    CategoryFragsModel("health", "Health", AppBGs.healthBG),
    CategoryFragsModel("science", "Science", AppBGs.scienceBG),
    CategoryFragsModel("sports", "Sports", AppBGs.sportBG),
    CategoryFragsModel("technology", "Technology", AppBGs.techBG),
  ];

  @override
  Widget build(BuildContext context) {
    var width=MediaQuery.of(context).size.width;
    var height=MediaQuery.of(context).size.height;
    var providor= Provider.of<AppProvider>(context);
    return Scaffold(
      drawer: DrawerBuilder(),
      appBar: AppBar(
        iconTheme: IconThemeData(color: Theme.of(context).secondaryHeaderColor),
        backgroundColor: Theme.of(context).primaryColor,
        title: Text("Home",style: Theme.of(context).textTheme.headlineLarge,).tr(),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(" Good Morning",style: Theme.of(context).textTheme.headlineLarge,).tr(),
          Text(" Here is Some News For You",style: Theme.of(context).textTheme.headlineLarge).tr(),
          Expanded(child: ListView.builder(itemBuilder: (context, index) => Container(
            margin: EdgeInsets.all(3),
            height:height*0.25 ,
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(24),color: Theme.of(context).secondaryHeaderColor),
            clipBehavior: Clip.antiAlias,
            child: Row(
              children: [
                Expanded(child: Image.asset(CatsModels[index].sideImage,fit: BoxFit.fill,height: double.infinity)),
                Expanded(child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Text(CatsModels[index].title,style: Theme.of(context).textTheme.labelLarge,).tr(),
                    Container(decoration: BoxDecoration(borderRadius: BorderRadius.circular(30),color: Colors.grey),
                    child: Row(
                      children: [
                        SizedBox(width: width*0.02,),
                        Text("View All",style:Theme.of(context).textTheme.headlineLarge ,).tr(),
                        Spacer(),
                        Container(
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(30),
                            color: Theme.of(context).primaryColor),
                          child: IconButton(onPressed: (){
                            Navigator.of(context).pushNamed(CategoryTab.routeName,arguments: CatsModels[index].id);
                          }, icon: Icon(Icons.arrow_forward_ios,color: Theme.of(context).secondaryHeaderColor,)),
                        )
                      ],
                    ),
                      height: height*0.052,
                      width: width*0.35,
                    )
                  ],
                ))
              ],
            ),
          ),
            itemCount: 7,
          )
          )

        ],
      ),
    );
  }
}
