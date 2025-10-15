import 'package:flutter/material.dart';

class FutureBuilderClass extends StatelessWidget {
  const FutureBuilderClass({super.key});

  final String imgUrl = '';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        title: Text("Future Builder"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              color: Colors.black12,
              height: 480,
              width: 280,
              child: FutureBuilder(
                future: getData(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return Center(child: CircularProgressIndicator());
                  } else {
                    return Center(child: Image.asset(imgUrl, fit: BoxFit.fill));
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<String> getData() async {
    await Future.delayed(Duration(seconds: 3));
    String imgUrl = "assets/images1.jpg";
    return imgUrl;
  }
}
