import 'package:flutter/material.dart';

void main() {
  runApp(MyWidget());
}

class MyWidget extends StatefulWidget {
  @override
  _MyWidgetState createState() => _MyWidgetState();
}

class _MyWidgetState extends State<MyWidget> {
  int compteur = 0;
  double degre = 0;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: Text("StatefulWidget"),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Atelier 4 - StatefulWidget",
                style: TextStyle(
                  fontSize: 22,
                  color: const Color.fromARGB(255, 102, 174, 232),
                ),
              ),
              SizedBox(height: 10),
              Text(
                "La valeur du compteur est : $compteur",
                style: TextStyle(
                  color: const Color.fromARGB(255, 198, 154, 87),
                ),
              ),
              SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  IconButton(
                      onPressed: () {
                        setState(() {
                          compteur--;
                        });
                      },
                      icon: Icon(Icons.remove)),
                  SizedBox(width: 10),
                  IconButton(
                      onPressed: () {
                        setState(() {
                          compteur = 0;
                        });
                      },
                      icon: Icon(Icons.refresh)),
                  SizedBox(width: 10),
                  IconButton(
                      onPressed: () {
                        setState(() {
                          compteur++;
                        });
                      },
                      icon: Icon(Icons.add)),
                ],
              ),
              SizedBox(height: 30),
              Text(
                "Merci de choisir le degré de rotation",
                style: TextStyle(
                  color: const Color.fromARGB(255, 181, 93, 86),
                ),
              ),
              Slider(
                value: degre,
                min: 0,
                max: 360,
                onChanged: (value) {
                  setState(() {
                    degre = value;
                  });
                },
              ),
              Text(
                "Le degré choisi est ${degre.toStringAsFixed(0)}°",
                style: TextStyle(
                  color: const Color.fromARGB(255, 122, 88, 180),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
