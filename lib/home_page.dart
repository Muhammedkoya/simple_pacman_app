import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:pacman/my_ghost.dart';
import 'package:pacman/my_path.dart';
import 'package:pacman/my_pixel.dart';
import 'package:pacman/my_player.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<int> barrier = [
    0,
    11,
    22,
    33,
    44,
    55,
    66,
    77,
    99,
    110,
    121,
    132,
    143,
    154,
    165,
    176,
    177,
    178,
    179,
    180,
    181,
    182,
    183,
    184,
    185,
    186,
    1,
    2,
    3,
    4,
    5,
    6,
    7,
    8,
    9,
    10,
    21,
    32,
    43,
    54,
    65,
    76,
    87,
    109,
    120,
    131,
    142,
    153,
    164,
    175,
    100,
    101,
    102,
    103,
    114,
    125,
    108,
    107,
    106,
    105,
    116,
    127,
    78,
    79,
    80,
    81,
    70,
    59,
    83,
    84,
    85,
    86,
    72,
    61,
    158,
    147,
    148,
    149,
    160,
    26,
    37,
    38,
    39,
    28,
    24,
    35,
    46,
    5730,
    41,
    52,
    63,
    57,
    30,
    123,
    134,
    145,
    156,
    129,
    140,
    151,
    162,
  ];

  List<int> food = [];

  List<int> eaten = [];

  static int noInRow = 11;
  int noOfSquare = noInRow * 17;
  int player = noInRow * 15 + 1;
  int ghost = noInRow*2 -2;
  static List<int> choices = [0,1];
  static var random = Random();
  int randomNo = choices[ random.nextInt(2)];

  

  String direction = 'right';

  bool mouthClosed = false;
  int score = 0;
  

  void getFood() {
    for (int i = 0; i < noOfSquare; i++) {
      if (!barrier.contains(i)) {
        food.add(i);
      }
    }
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    getFood();
  }

  void moveGhost (){
    
  }

  void moveGhostLeft(){
    if(!barrier.contains(ghost-1)){
     setState(() {
       ghost--;
     });
    }else{
      choices=[0,1,2,3];
      choices.remove(0);
      randomNo =  choices[ random.nextInt(choices.length)];
    }
  }

  void moveGhostRight(){
    if (!barrier.contains(ghost + 1)) {
      setState(() {
        ghost++;  
      });
    }else{
      choices=[0,1,2,3];
      choices.remove(2);
      randomNo =  choices[ random.nextInt(choices.length)];
    }
  }

  void moveGhostUp() {
    if (!barrier.contains(ghost - noInRow)) {
      setState(() {
        ghost-= noInRow; 
      });
    }else{
      choices=[0,1,2,3];
      choices.remove(3);
      randomNo =  choices[ random.nextInt(choices.length)];
    }
  }

  void moveGhostDown() {
    if (!barrier.contains(ghost + noInRow)) {
      setState(() {
        ghost+= noInRow;  
      });
    }else{
      choices=[0,1,2,3];
      choices.remove(1);
      randomNo =  choices[ random.nextInt(choices.length)];
    }
  }

  void startGame() {
    Timer.periodic(Duration(milliseconds: 300), (timer) {
      setState(() {
        mouthClosed = !mouthClosed;
        //moveGhost();
      });

    switch (randomNo) {
      case 0:
       moveGhostLeft();
       break;
      case 1:
       moveGhostDown();
       break;
      case 2:
       moveGhostRight();
       break;
      case 3:
       moveGhostUp();
       break;
      default:
    }

      switch (direction) {
        case 'right':
          moveRight();
          break;

        case 'left':
          moveLeft();
          break;

        case 'up':
          moveUP();
          break;

        case 'down':
          moveDown();
          break;

        default:
      }
    });
  }

  void moveRight() {
    if (!barrier.contains(player + 1)) {
      setState(() {
        food.remove(player);
        score++;
        player++;
        
      });
    }
  }

  void moveLeft() {
    if (!barrier.contains(player - 1)) {
      setState(() {
        food.remove(player);
        score++;
        player--;
        
      });
    }
  }

  void moveUP() {
    if (!barrier.contains(player - noInRow)) {
      setState(() {
         food.remove(player);
        score++;
        player = player - noInRow;
       
      });
    }
  }

  void moveDown() {
    if (!barrier.contains(player + noInRow)) {
      setState(() {
        food.remove(player);
        score++;
        player = player + noInRow;
        
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            flex: 7,
            child: GestureDetector(
              onHorizontalDragUpdate: (details) {
                if (details.delta.dx > 0) {
                  setState(() {
                    direction = 'right';
                  });
                } else {
                  setState(() {
                    direction = 'left';
                  });
                }
                //startGame();
              },
              onVerticalDragUpdate: (details) {
                if (details.delta.dy > 0) {
                  setState(() {
                    direction = 'down';
                  });
                } else {
                  setState(() {
                    direction = 'up';
                  });
                }
                //startGame();
              },
              child: Container(
                color: Colors.black,
                child: GridView.builder(
                  padding: EdgeInsets.only(top: 70, bottom: 3),
                  physics: NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: noInRow,
                  ),
                  itemCount: noOfSquare,
                  itemBuilder: (context, index) {
                    
                    if(index==ghost){
                      return MyGhost();
                    }
                    if (mouthClosed && player == index) {
                      return Container(
                        margin: EdgeInsets.all(9),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.yellow[700],
                        ),
                      );
                    } else if (player == index) {
                      eaten.add(player);
                      switch (direction) {
                        case 'left':
                          return Transform.rotate(angle: pi, child: MyPlayer());
                          break;
                        case 'up':
                          return Transform.rotate(
                            angle: 3 * pi / 2,
                            child: MyPlayer(),
                          );
                          break;
                        case 'down':
                          return Transform.rotate(
                            angle: pi / 2,
                            child: MyPlayer(),
                          );
                          break;
                        default:
                          return MyPlayer();
                      }
                    } else if (barrier.contains(index)) {
                      return MyPixel(
                        value: index.toString(),
                        innerColor: Colors.blue[700],
                        outerColor: Colors.blue[900],
                      );
                    } else {
                      if (food.contains(index)) {
                        return MyPath(
                          innerColor: Colors.yellow,
                          outerColor: Colors.black,
                        );
                      } else {
                        return MyPath(
                          innerColor: Colors.black,
                          outerColor: Colors.black,
                        );
                      }
                    }
                  },
                ),
              ),
            ),
          ),
          Expanded(
            flex: 2,
            child: Container(
              color: Colors.black,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Container(
                    child: Row(
                      children: [
                        Text(
                          "S c o r e : ",
                          style: TextStyle(color: Colors.white, fontSize: 30),
                        ),
                        Text(
                          score.toString(),
                          style: TextStyle(color: Colors.white, fontSize: 25),
                        ),
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: startGame,
                    child: Text(
                      "P L A Y",
                      style: TextStyle(color: Colors.white, fontSize: 30),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
    ;
  }
}
