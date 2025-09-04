import 'package:flutter/material.dart';

/*the purpose of this syntax is to import the Flutter Material Design Library widgets
tools for building the Material Design UI (goggle design System)

import - dart keyword to include external libraries

package:flutter - refers to the material package that comes with flutter

this is Essential for Building Flutter Apps w/a standard UI.
* */

void main(){ // Entry point of a flutter app
  runApp(const MyApp());// runApp() that initialize the app and attached the root widget(MyApp) to the screen.
  //creates an instance of the MyApp widget, what marked cont for compile-time(inmutable)

}

class MyApp extends StatelessWidget {
  //MyApp is a custom class that extends StatelessWidget
  //StatelessWidget = base class for widgets that do not hold mutable state
  const MyApp({super.key});//constructor

@override
  Widget build(BuildContext context){
  return MaterialApp(// app structure
      title: 'hello flutter',
      theme: ThemeData(//primary color palette
        primarySwatch: Colors.red,
      ),
      home: const MyHomePage(),//initial screen
  );

  }
}

class MyHomePage extends StatelessWidget {

  const MyHomePage({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(
        title: const Text("Hello Flutter App"),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.network('assets/Movie.jpg',
              width: 400,
              height: 600,),
              const SizedBox(height: 5,),
              const Text(
                'The Amazing Spiderman 2',
              style: TextStyle(fontSize: 30,color: Colors.red),
            ),
             Text(
              "Sypnosis",
               style: TextStyle(fontSize: 25,color:Colors.blue),
            ),
              Text(
                "We've always known that Spider-Man's most important conflict has been within himself: the struggle between the ordinary obligations of Peter Parker and the extraordinary responsibilities of Spider-Man. But in The Amazing Spider-Man 2, Peter Parker finds that his greatest battle is about to begin. It's great to be Spider-Man. For Peter Parker, there's no feeling quite like swinging between skyscrapers, embracing being the hero, and spending time with Gwen. But being Spider-Man comes at a price: only Spider-Man can protect his fellow New Yorkers from the formidable villains that threaten the city. With the emergence of Electro, Peter must confront a foe far more powerful than he. And as his old friend, Harry Osborn, returns, Peter comes to realize that all of his enemies have one thing in common: Oscorp.",
                style: TextStyle(fontSize: 15),textAlign: TextAlign.center,

              )
          ],
        )
      )
    );
  }
}