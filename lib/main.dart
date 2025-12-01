import 'package:flutter/material.dart';
import 'package:uniqlo/Model/uniqlo.dart';

void main() {
  runApp(const Alp());
}

class Alp extends StatelessWidget {
  const Alp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black
        )
      ),
      home: const MyHomePage(title: 'Uniqlo Store'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: SafeArea(child: Container(
        child: ListView.builder(
          itemBuilder: (BuildContext context, int index)
          {
            return buildRecipeCard(Uniqlo.samples[index]);
          },
          itemCount: Uniqlo.samples.length
        ),
      ),
      ) 
    );
  }

  Widget buildRecipeCard(Uniqlo uniqlo) {
    return Card(
      child: Column(
        children: <Widget>[
          Image(
            image: AssetImage(uniqlo.imageUrl),
            width: 150,
            height: 200,
            fit: BoxFit.cover,
            ),
          Text(uniqlo.imgLabel),
        ],
      )
    );
  }

}
