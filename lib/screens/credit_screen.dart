import 'package:flutter/material.dart';
import 'package:package_info/package_info.dart';
//import 'package:url_launcher/url_launcher.dart';

import 'package:thuso_covid_19/screens/loading_screen.dart';

class CreditScreen extends StatefulWidget {
  @override
  _CreditScreenState createState() => _CreditScreenState();
}

class _CreditScreenState extends State<CreditScreen> {
  PackageInfo packageInfo;
  bool gotInfo = false;

  @override
  void initState() {
    super.initState();
    info();
  }

  // get package data
  void info() async {
    packageInfo = await PackageInfo.fromPlatform();
    setState(() {
      gotInfo = true;
    });
  }

  //Show a dialog, that will show all package license
  void licenses(BuildContext ctx) {
    showAboutDialog(
        context: ctx,
        applicationIcon: Image.asset(
          'assets/logo.png',
          height: 60,
        ),
        applicationName: "Thuso-COVID-19",
        applicationLegalese: "@All Copyright Reserved",
        applicationVersion: packageInfo.version,
        children: <Widget>[]);
  }

  @override
  Widget build(BuildContext context) {
    if (gotInfo == false) {
      return LoadingScreen();
    }
    return Container(
      padding: EdgeInsets.fromLTRB(30, 50, 30, 30),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Image.asset(
                'assets/logo.png',
                height: 110,
              ),
              SizedBox(
                height: 15,
              ),
              Text(
                "Thuso-COVID-19",
                style: TextStyle(
                    color: Color(0xff057163),
                    fontWeight: FontWeight.w600,
                    fontSize: 24),
              ),
              Text(
                "Version ${packageInfo.version}",
                style: TextStyle(color: Color(0xff057163)),
              ),
              SizedBox(
                height: 20,
              ),
              OutlineButton(
                borderSide: BorderSide(color: Color(0xff026c5d)),
                splashColor: Color(0xffe9f4f3),
                highlightColor: Color(0xffe9f4f3),
                textColor: Color(0xff026c5d),
                child: Text("License"),
                onPressed: () {
                  licenses(context);
                },
              ),
              SizedBox(
                height: 10,
              ),
              Text(
                "Thuso-Covid-19 is an open source app made with Flutter framework to provide the status of Covid-19 pandemic all over the world. It shows all the affected, recovered and dead count for each country in a form of graph.",
                style: TextStyle(fontSize: 15, color: Color(0xff057163)),
                textAlign: TextAlign.left,
              ),
            ],
          ),
          Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              Container(
                padding: EdgeInsets.all(10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: <Widget>[
                    Text(
                      "For the welness of people at heart",
                      style: TextStyle(fontSize: 18),
                    ),
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Text("Made with "),
                  Icon(
                    Icons.favorite,
                    color: Colors.red,
                    size: 16,
                  ),
                  Text(" by "),
                  Text(
                    "Thuso Kgaffe",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  )
                ],
              )
            ],
          ),
        ],
      ),
    );
  }
}
