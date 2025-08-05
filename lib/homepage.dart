// ignore_for_file: avoid_unnecessary_containers, prefer_const_literals_to_create_immutables, prefer_const_constructors, unused_local_variable, dead_code, prefer_typing_uninitialized_variables, unused_element

import 'dart:async';
import 'dart:math';

import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:mopacman/ghost.dart';
import 'package:mopacman/ghost2.dart';
import 'package:mopacman/ghost3.dart';
import 'package:mopacman/path.dart';
import 'package:mopacman/pixel.dart';
import 'package:mopacman/player.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  // val
  static int numberInRow = 11;
  int numberOfSquares = numberInRow * 17;
  int player = numberInRow * 15 + 1;
  int ghost = numberInRow * 2 - 2;
  int ghost2 = numberInRow * 9 - 1;
  int ghost3 = numberInRow * 11 - 2;
  bool preGame = true;
  bool mouthClosed = false;
  var controller;
  int score = 0;
  bool paused = false;
  AudioPlayer advancePlayer = AudioPlayer();
  AudioPlayer advancePlater2 = AudioPlayer();
  // AudioCache audioInGame = AudioCache(prefix: 'assets/');
  AudioCache audioManch = AudioCache(prefix: 'assets/');
  AudioCache audioDeath = AudioCache(prefix: 'assets/');
  AudioCache audioPaused = AudioCache(prefix: 'assets/');
  // final AudioPlayer _audioPlayer = AudioPlayer();

  // barries numbers
  List<int> barries = [
    0,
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
    175,
    164,
    153,
    142,
    131,
    120,
    109,
    87,
    76,
    65,
    54,
    43,
    32,
    21,
    78,
    79,
    80,
    100,
    101,
    102,
    84,
    85,
    86,
    106,
    107,
    108,
    24,
    35,
    46,
    57,
    30,
    41,
    52,
    63,
    81,
    70,
    59,
    61,
    72,
    83,
    26,
    28,
    37,
    38,
    39,
    123,
    134,
    145,
    156,
    129,
    140,
    151,
    162,
    103,
    114,
    125,
    105,
    116,
    127,
    147,
    148,
    149,
    158,
    160,
  ];

  List<int> food = [];

  String direction = 'right';
  String ghostLast = 'left';
  String ghostLast2 = 'left';
  String ghostLast3 = 'down';

  // start Game
  void startGame() async {
    if (preGame) {
      advancePlayer = AudioPlayer();
      AudioCache.instance = AudioCache(prefix: "");
      final audioPlayer = AudioPlayer();
      await audioPlayer.play(AssetSource('assets/audio/pacman_beginning.wav'));
      preGame = false;
      getFood();
      await audioPlayer.setReleaseMode(ReleaseMode.loop);
    }
    // new edited for paused game
    Timer.periodic(Duration(milliseconds: 10), (timer) async {
      AudioCache.instance =
          AudioCache(prefix: "assets/audio/pacman_beginning.wav");
      final audioPlayer = AudioPlayer();
      if (paused) {
      } else {
        await audioPlayer.resume();
      }
      if (player == ghost || player == ghost2 || player == ghost3) {
        AudioCache.instance = AudioCache(prefix: "");
        final audioDeath = AudioPlayer();

        await audioDeath.play(AssetSource('assets/audio/pacman_death.wav'));
        setState(() {
          player = -1;
        });
        // new

        showGameOverDialog();
        @override
        void dispose() {
          timer.cancel(); // Cancel the timer
          super.dispose();
        }
      }
    });

    Timer.periodic(Duration(milliseconds: 230), (timer) {
      if (!paused) {
        moveGhost();
        moveGhos2();
        moveGhost3();
      }
    });
    // end
    Timer.periodic(Duration(milliseconds: 180), (timer) {
      setState(() {
        mouthClosed = !mouthClosed;
      });
      if (food.contains(player)) {
        food.remove(player);
        score++;
      }
      switch (direction) {
        case 'left':
          moveLeft();
          break;
        case 'right':
          moveRight();
          break;

        case 'up':
          moveUp();
          break;
        case 'down':
          moveDown();
          break;
      }
    });
  }

  void newGame() {
    setState(() {
      player = numberInRow * 15 + 1;
      ghost = numberInRow * 2 - 2;
      ghost2 = numberInRow * 9 - 1;
      ghost3 = numberInRow * 11 - 2;
      paused = false;
      preGame = false;
      mouthClosed = false;
      direction = 'right';
      food.clear();
      getFood();
      score = 0;
      Navigator.pop(context);
    });
  }

  void showGameOverDialog() {
    showDialog(
      barrierDismissible: false,
      barrierColor: Color.fromARGB(180, 240, 80, 80),
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: const Color.fromARGB(0, 0, 0, 0),
        title: Text(
          textAlign: TextAlign.center,
          'Game Over!',
          style: TextStyle(color: Colors.white, fontSize: 40),
        ),
        content: Text(
          'Your Score is: $score',
          style: TextStyle(
              color: Colors.white, fontWeight: FontWeight.bold, fontSize: 35),
        ),
        actions: [
          Center(
            child: MaterialButton(
              onPressed: () {
                newGame();
              },
              child: Text(
                'Play Again',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void getFood() {
    for (int i = 0; i < numberOfSquares; i++) {
      if (!barries.contains(i)) {
        food.add(i);
      }
    }
  }

  void moveLeft() {
    if (!barries.contains(player - 1)) {
      setState(() {
        player--;
      });
    }
  }

  void moveRight() {
    if (!barries.contains(player + 1)) {
      setState(() {
        player++;
      });
    }
  }

  void moveUp() {
    if (!barries.contains(player - numberInRow)) {
      setState(() {
        player -= numberInRow;
      });
    }
  }

  void moveDown() {
    if (!barries.contains(player + numberInRow)) {
      setState(() {
        player += numberInRow;
      });
    }
  }

  void moveGhost() {
    switch (ghostLast) {
      case "left":
        if (!barries.contains(ghost - 1)) {
          setState(() {
            ghost--;
          });
        } else {
          if (!barries.contains(ghost + numberInRow)) {
            setState(() {
              ghost += numberInRow;
              ghostLast = 'down';
            });
          } else if (!barries.contains(ghost + 1)) {
            setState(() {
              ghost++;
              ghostLast = "right";
            });
          } else if (!barries.contains(ghost - numberInRow)) {
            setState(() {
              ghost -= numberInRow;
              ghostLast = "up";
            });
          }
        }
        break;
      case "right":
        if (!barries.contains(ghost + 1)) {
          setState(() {
            ghost++;
          });
        } else {
          if (!barries.contains(ghost - numberInRow)) {
            setState(() {
              ghost -= numberInRow;
              ghostLast = 'up';
            });
          } else if (!barries.contains(ghost - 1)) {
            setState(() {
              ghost--;
              ghostLast = "left";
            });
          } else if (!barries.contains(ghost + numberInRow)) {
            setState(() {
              ghost += numberInRow;
              ghostLast = "down";
            });
          }
        }
        break;
      case "up":
        if (!barries.contains(ghost - numberInRow)) {
          setState(() {
            ghost -= numberInRow;
            ghostLast = 'up';
          });
        } else {
          if (!barries.contains(ghost + 1)) {
            setState(() {
              ghost++;
              ghostLast = 'right';
            });
          } else if (!barries.contains(ghost - 1)) {
            setState(() {
              ghost--;
              ghostLast = "left";
            });
          } else if (!barries.contains(ghost + numberInRow)) {
            setState(() {
              ghost += numberInRow;
              ghostLast = "down";
            });
          }
        }
        break;
      case "down":
        if (!barries.contains(ghost + numberInRow)) {
          setState(() {
            ghost += numberInRow;
            ghostLast = 'down';
          });
        } else {
          if (!barries.contains(ghost - 1)) {
            setState(() {
              ghost--;
              ghostLast = 'left';
            });
          } else if (!barries.contains(ghost + 1)) {
            setState(() {
              ghost++;
              ghostLast = "right";
            });
          } else if (!barries.contains(ghost - numberInRow)) {
            setState(() {
              ghost -= numberInRow;
              ghostLast = "down";
            });
          }
        }
        break;
    }
  }

  void resttart() {
    startGame();
  }

  // move Ghost number 2
  void moveGhos2() {
    switch (ghostLast2) {
      case "left":
        if (!barries.contains(ghost2 - 1)) {
          setState(() {
            ghost2--;
          });
        } else {
          if (!barries.contains(ghost2 + numberInRow)) {
            setState(() {
              ghost2 += numberInRow;
              ghostLast2 = 'down';
            });
          } else if (!barries.contains(ghost2 + 1)) {
            setState(() {
              ghost2++;
              ghostLast2 = "right";
            });
          } else if (!barries.contains(ghost2 - numberInRow)) {
            setState(() {
              ghost2 -= numberInRow;
              ghostLast2 = "up";
            });
          }
        }

      case "right":
        if (!barries.contains(ghost2 + 1)) {
          setState(() {
            ghost2++;
          });
        } else {
          if (!barries.contains(ghost2 - numberInRow)) {
            setState(() {
              ghost2 -= numberInRow;
              ghostLast2 = 'up';
            });
          } else if (!barries.contains(ghost2 - 1)) {
            setState(() {
              ghost2--;
              ghostLast2 = "left";
            });
          } else if (!barries.contains(ghost2 + numberInRow)) {
            setState(() {
              ghost2 += numberInRow;
              ghostLast2 = "down";
            });
          }
        }
        break;
      case "up":
        if (!barries.contains(ghost2 - numberInRow)) {
          setState(() {
            ghost2 -= numberInRow;
            ghostLast2 = 'up';
          });
        } else {
          if (!barries.contains(ghost2 + 1)) {
            setState(() {
              ghost2++;
              ghostLast2 = 'right';
            });
          } else if (!barries.contains(ghost2 - 1)) {
            setState(() {
              ghost2--;
              ghostLast2 = "left";
            });
          } else if (!barries.contains(ghost2 + numberInRow)) {
            setState(() {
              ghost2 += numberInRow;
              ghostLast2 = "down";
            });
          }
        }
        break;
      case "down":
        if (!barries.contains(ghost2 + numberInRow)) {
          setState(() {
            ghost2 += numberInRow;
            ghostLast2 = 'down';
          });
        } else {
          if (!barries.contains(ghost2 - 1)) {
            setState(() {
              ghost2--;
              ghostLast2 = 'left';
            });
          } else if (!barries.contains(ghost2 + 1)) {
            setState(() {
              ghost2++;
              ghostLast2 = "right";
            });
          } else if (!barries.contains(ghost2 - numberInRow)) {
            setState(() {
              ghost2 -= numberInRow;
              ghostLast2 = "down";
            });
          }
        }
        break;
    }
  }

  void moveGhost3() {
    switch (ghostLast3) {
      case "left":
        if (!barries.contains(ghost3 - 1)) {
          setState(() {
            ghost3--;
          });
        } else {
          if (!barries.contains(ghost3 + numberInRow)) {
            setState(() {
              ghost3 += numberInRow;
              ghostLast3 = 'down';
            });
          } else if (!barries.contains(ghost3 + 1)) {
            setState(() {
              ghost3++;
              ghostLast3 = "right";
            });
          } else if (!barries.contains(ghost3 - numberInRow)) {
            setState(() {
              ghost3 -= numberInRow;
              ghostLast3 = "up";
            });
          }
        }

      case "right":
        if (!barries.contains(ghost3 + 1)) {
          setState(() {
            ghost3++;
          });
        } else {
          if (!barries.contains(ghost3 - numberInRow)) {
            setState(() {
              ghost3 -= numberInRow;
              ghostLast3 = 'up';
            });
          } else if (!barries.contains(ghost3 - 1)) {
            setState(() {
              ghost3--;
              ghostLast3 = "left";
            });
          } else if (!barries.contains(ghost3 + numberInRow)) {
            setState(() {
              ghost3 += numberInRow;
              ghostLast3 = "down";
            });
          }
        }
        break;
      case "up":
        if (!barries.contains(ghost3 - numberInRow)) {
          setState(() {
            ghost3 -= numberInRow;
            ghostLast3 = 'up';
          });
        } else {
          if (!barries.contains(ghost3 + 1)) {
            setState(() {
              ghost3++;
              ghostLast3 = 'right';
            });
          } else if (!barries.contains(ghost3 - 1)) {
            setState(() {
              ghost3--;
              ghostLast3 = "left";
            });
          } else if (!barries.contains(ghost3 + numberInRow)) {
            setState(() {
              ghost3 += numberInRow;
              ghostLast3 = "down";
            });
          }
        }
        break;
      case "down":
        if (!barries.contains(ghost3 + numberInRow)) {
          setState(() {
            ghost3 += numberInRow;
            ghostLast3 = 'down';
          });
        } else {
          if (!barries.contains(ghost3 - 1)) {
            setState(() {
              ghost3--;
              ghostLast3 = 'left';
            });
          } else if (!barries.contains(ghost3 + 1)) {
            setState(() {
              ghost3++;
              ghostLast3 = "right";
            });
          } else if (!barries.contains(ghost3 - numberInRow)) {
            setState(() {
              ghost3 -= numberInRow;
              ghostLast3 = "down";
            });
          }
        }
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Column(
        children: [
          Expanded(
            flex: 5,
            child: GestureDetector(
              onVerticalDragUpdate: (details) {
                if (details.delta.dy > 0) {
                  direction = 'down';
                } else if (details.delta.dy < 0) {
                  direction = 'up';
                }
              },
              onHorizontalDragUpdate: (details) {
                if (details.delta.dx > 0) {
                  direction = 'right';
                } else if (details.delta.dx < 0) {
                  direction = 'left';
                }
              },
              child: Container(
                child: GridView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: numberOfSquares,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: numberInRow),
                    itemBuilder: (BuildContext context, int index) {
                      if (mouthClosed && player == index) {
                        return Padding(
                          padding: EdgeInsets.all(4),
                          child: Container(
                            decoration: BoxDecoration(
                                color: Colors.yellow, shape: BoxShape.circle),
                          ),
                        );
                      } else if (player == index) {
                        switch (direction) {
                          case 'left':
                            return Transform.rotate(
                                angle: pi, child: MyPlayer());
                            break;
                          case 'right':
                            return MyPlayer();
                            break;
                          case 'up':
                            return Transform.rotate(
                                angle: 3 * pi / 2, child: MyPlayer());
                            break;
                          case 'down':
                            return Transform.rotate(
                                angle: pi / 2, child: MyPlayer());
                            // I can remove (break) word
                            break;
                          default:
                            return MyPlayer();
                        }
                      } else if (ghost == index) {
                        return MyGhost();
                      } else if (ghost2 == index) {
                        return MyGhost2();
                      } else if (ghost3 == index) {
                        return MyGhost3();
                      } else if (barries.contains(index)) {
                        return MyPixel(
                          innerColor: Colors.blue[800],
                          outerColor: Colors.blue[900],
                          // child: Text(index.toString()),
                        );
                      } else if (food.contains(index) || preGame) {
                        return MyPath(
                          innerColor: Colors.yellow,
                          outerColor: Colors.black,
                        );
                      } else {
                        return const MyPath(
                          innerColor: Colors.black,
                          outerColor: Colors.black,
                        );
                      }
                    }),
              ),
            ),
          ),
          Expanded(
            child: Container(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text('SCORE :  $score',
                      style: TextStyle(color: Colors.white, fontSize: 35)),
                  GestureDetector(
                    onTap: startGame,
                    child: Text('PLAY !',
                        style: TextStyle(color: Colors.white, fontSize: 35)),
                  ),
                  if (!paused)
                    GestureDetector(
                      child: Icon(
                        Icons.pause_circle_filled,
                        color: Colors.pink,
                      ),
                      onTap: () async {
                        if (!paused) {
                          AudioCache.instance = AudioCache(prefix: "");
                          final audioDeath = AudioPlayer();
                          await audioDeath.play(
                              AssetSource('assets/audio/pacman_beginning.wav'));

                          await audioDeath.stop();
                          paused = true;
                        } else {
                          paused = false;
                        }
                        Icon(Icons.play_arrow);
                      },
                    ),
                  if (paused)
                    GestureDetector(
                      child: Icon(Icons.play_arrow),
                      onTap: () {
                        if (paused) {
                        } else {
                          paused = true;
                        }
                      },
                    )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
