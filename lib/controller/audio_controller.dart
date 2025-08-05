// import 'dart:async';

// import 'package:audioplayers/audioplayers.dart';
// import 'package:flutter/material.dart';

// class AudioController {
//   static bool preGame = true;

//   static AudioPlayer advancePlayer = AudioPlayer();

//   static void startGame() async {
//     if (preGame) {
//       advancePlayer = AudioPlayer();
//       AudioCache.instance = AudioCache(prefix: "");
//       final player = AudioPlayer();
//       await player.play(AssetSource('assets/audio/pacman_beginning.wav'));

//       preGame = false;
//       getFood();
//     }

//     // Timer.periodic(Duration(milliseconds: 200), (timer) {
//     //   setState(() {
//     //     mouthClosed = !mouthClosed;
//     //   });
//     //   if (food.contains(player)) {
//     //     food.remove(player);
//     //     score++;
//     //   }
//       switch (direction) {
//         case 'left':
//           moveLeft();
//           break;
//         case 'right':
//           moveRight();
//           break;

//         case 'up':
//           moveUp();
//           break;
//         case 'down':
//           moveDown();
//           break;
//       }
//     }
//     // );

//     Timer.periodic(Duration(milliseconds: 190), (timer) {
//       if (!paused) {
//         moveGhost();
//       }
//     });
//   }

//   static void getFood() {
//     for (int i = 0; i < numberOfSquares; i++) {
//       if (!barries.contains(i)) {
//         food.add(i);
//       }
//     }
//   }
// // }
