import 'package:flutter/material.dart';
import 'constants.dart';

class CharacterPage extends StatelessWidget {
  final int index;

  const CharacterPage(this.index, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xff0D0C11),
      body: SingleChildScrollView(
        child: ShaderMask(
          shaderCallback: (bounds) {
            return RadialGradient(
              colors: [Colors.lightGreen, Colors.white],
            ).createShader(bounds);
          },
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                children: [
                  SizedBox(
                    height: MediaQuery.of(context).size.height / 2,
                    width: MediaQuery.of(context).size.height,
                    child: Hero(
                      tag: characterList[index]['imgUrl']!,
                      child: Image.asset(
                        characterList[index]['imgUrl']!,
                        fit: BoxFit.fill,
                      ),
                    ),
                  ),
                  Positioned(
                    top: 50,
                    child: IconButton(
                      onPressed: () {
                        Navigator.pop(context);
                      },
                      icon: Icon(
                        Icons.arrow_back_ios,
                        size: 30,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  Positioned(
                    bottom: 10,
                    left: 20,
                    child: Image.asset('assets/images/nametag.png'),
                  ),
                  Positioned(
                    bottom: 25,
                    left: 20,
                    child: Text(
                      characterList[index]['real_name']!,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      characterList[index]['hero_name']!.toUpperCase(),
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    SizedBox(height: 10),
                    TweenAnimationBuilder(
                      tween: Tween<double>(begin: 0, end: 1),
                      duration: const Duration(milliseconds: 800),
                      builder:
                          (BuildContext context, double value, Widget? child) {
                            return Opacity(
                              opacity: value,
                              child: Padding(
                                padding: EdgeInsets.only(top: 20 * (1 - value)),
                                child: child,
                              ),
                            );
                          },
                    ),
                    Text(
                      characterList[index]['description']!,
                      style: TextStyle(color: Colors.white),
                      textAlign: TextAlign.justify,
                    ),
                    NewsCard(index: 0),
                    NewsCard(index: 1),
                    NewsCard(index: 2),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NewsCard extends StatelessWidget {
  final int index = 0;
  const NewsCard({super.key, index});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: Row(
        children: [
          SizedBox(
            width: MediaQuery.of(context).size.width / 2 - 25,
            child: Image.asset(latestNews[index]['imgUrl']!),
          ),
          SizedBox(width: 10),
          SizedBox(
            width: MediaQuery.of(context).size.width / 2 - 25,
            child: Column(
              children: [
                Text(
                  latestNews[index]['tag']!,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
                Text(
                  latestNews[index]['title']!,
                  style: TextStyle(color: Colors.white, fontSize: 12),
                  textAlign: TextAlign.justify,
                ),
                SizedBox(height: 10),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
