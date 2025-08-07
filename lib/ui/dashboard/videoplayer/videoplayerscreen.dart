
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:rainboweduzone/common/app_colors.dart';
import 'package:youtube_player_flutter/youtube_player_flutter.dart';




class VideoPlayerScreen extends StatefulWidget {
  final String url;

  const VideoPlayerScreen({super.key, required this.url});

  @override
  State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
}

class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
  late YoutubePlayerController _controller;
  double _currentVolume = 50; // Initial volume (0-100)
  bool _isPaused = false; // Track if video is paused
  PlayerState _playerState = PlayerState.buffering; // Track player state

  static const platform = MethodChannel('secureScreen');

  @override
  void initState() {
    _enableSecureScreen();

    super.initState();
    print("ffdssfdsfdsfs---=====>  " + widget.url);
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: primaryColor,
        statusBarBrightness: Brightness.dark,
        statusBarIconBrightness: Brightness.dark));

    // _controller = YoutubePlayerController(
    //   initialVideoId: YoutubePlayer.convertUrlToId(widget.url)!,
    //   flags: YoutubePlayerFlags(
    //     autoPlay: true,
    //     mute: false,
    //   ),
    // );

    _controller = YoutubePlayerController(
      initialVideoId: YoutubePlayer.convertUrlToId(widget.url)!,
      flags: YoutubePlayerFlags(autoPlay: true, mute: false),
    )..addListener(() {
      setState(() {
        _playerState = _controller.value.playerState;

        _isPaused = _controller.value.playerState == PlayerState.paused;
      });
    });



    // Play or Pause Video
    _controller.play();
    _controller.pause();
    //_controller.setVolume(100);
  }


  /// Prevent screen recording & screenshots


  Future<void> _enableSecureScreen() async {
    try {
      await platform.invokeMethod('enableSecureFlag');
    } catch (e) {
      print("Error enabling secure flag: $e");
    }
  }

  Future<void> _disableSecureScreen() async {
    try {
      await platform.invokeMethod('disableSecureFlag');
    } catch (e) {
      print("Error disabling secure flag: $e");
    }
  }


  @override
  void dispose() {
    //_controller.disableFullScreen(context);
    _controller.dispose();
    _disableSecureScreen();
    // Reset to portrait mode when video ends
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
        statusBarColor: primaryColor,
        statusBarBrightness: Brightness.dark,
        statusBarIconBrightness: Brightness.dark));
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SystemChrome.setPreferredOrientations(
        [DeviceOrientation.landscapeLeft, DeviceOrientation.landscapeRight]);
    final Size screenSize = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: blackColor,
      // appBar: DesignConfig.appBar2(context, double.infinity, "Video Player"),
      body: WillPopScope(
        onWillPop: () async {
          // Set the status bar color before navigating back
          /*SystemChrome.setSystemUIOverlayStyle(SystemUiOverlayStyle(
            statusBarColor: Colors.blue, // Set your desired color here
            statusBarIconBrightness:
                Brightness.light, // Adjust icon brightness if needed
          ));*/
          Navigator.pop(context);
          return true;
        },
        child: YoutubePlayerBuilder(
          onEnterFullScreen: () {
            /*SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: [
              SystemUiOverlay.top,
            ]);*/
            SystemChrome.setEnabledSystemUIMode(
                SystemUiMode.immersiveSticky);
            SystemChrome.setPreferredOrientations([
              DeviceOrientation.landscapeLeft,
              DeviceOrientation.landscapeRight,
            ]);
          },
          onExitFullScreen: () {
            SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
                overlays: SystemUiOverlay.values);
            SystemChrome.setPreferredOrientations([
              DeviceOrientation.portraitUp,
            ]);
          },

          player: YoutubePlayer(
            liveUIColor: Colors.amber,

            controller: _controller,
            showVideoProgressIndicator: true,
            aspectRatio: 16 / 7,
            progressIndicatorColor: primaryColor,
            thumbnail: Container(color: Colors.transparent,),
            bottomActions: [
              CurrentPosition(),
              ProgressBar(isExpanded: true),

              // Volume Control
              IconButton(
                icon: Icon(Icons.volume_up, color: Colors.white),
                onPressed: () {
                  _showVolumeControl(context); // Max Volume
                },
              ),

              // Playback Speed Control
              PopupMenuButton<double>(
                icon: Icon(Icons.speed, color: Colors.white),
                onSelected: (speed) {
                  _controller.setPlaybackRate(speed);
                },
                itemBuilder: (context) => [
                  PopupMenuItem(value: 0.25, child: Text("0.25x")),
                  PopupMenuItem(value: 0.5, child: Text("0.5x")),
                  PopupMenuItem(value: 1.0, child: Text("1.0x (Normal)")),
                  PopupMenuItem(value: 1.5, child: Text("1.5x")),
                  PopupMenuItem(value: 2.0, child: Text("2.0x")),
                ],
              ),

              IconButton(
                icon: Icon(Icons.replay_10, color: Colors.white),
                onPressed: () {
                  _controller.seekTo(
                    _controller.value.position - Duration(seconds: 10),
                  );
                },
              ),

              // Fast Forward Button
              IconButton(
                icon: Icon(Icons.forward_10, color: Colors.white),
                onPressed: () {
                  _controller.seekTo(
                    _controller.value.position + Duration(seconds: 10),
                  );
                },
              ),

              // Quality Selection (Custom Modal)
              IconButton(
                icon: Icon(Icons.high_quality, color: Colors.white),
                onPressed: () {
                  _showQualitySelection(context);
                },
              ),
            ],
          ),
          builder: (context, player) {
            return player;
          },
        ),
        /*YoutubePlayerBuilder(
          onEnterFullScreen: () {
            SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: [
              SystemUiOverlay.top,
            ]);
          },
          player: YoutubePlayer(
            controller: _controller,
            showVideoProgressIndicator: true,
            aspectRatio: 16 / 7,
            progressIndicatorColor: primaryColor,
            bottomActions: [
              CurrentPosition(),
              ProgressBar(isExpanded: true),
              IconButton(
                icon: Icon(Icons.volume_up, color: Colors.white,),
                onPressed: () => _controller.setVolume(100), // Set volume when pressed
              ),
              IconButton(
                icon: Icon(Icons.speed, color: Colors.white,),
                onPressed: () => _controller.setPlaybackRate(5), // Set volume when pressed
              ),
            ],
          ),
          builder: (context, player) {
            return player;
          },
        ),*/
      ),
    );
  }

  void _showVolumeControl(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Container(
              padding: EdgeInsets.all(16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text("Adjust Volume",
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Slider(
                    value: _currentVolume,
                    min: 0,
                    max: 100,
                    divisions: 10,
                    label: _currentVolume.round().toString(),
                    onChanged: (double value) {
                      setState(() {
                        _currentVolume = value;
                      });
                      _controller.setVolume(value.toInt()); // Update volume
                    },
                  ),
                  Text("Volume: ${_currentVolume.toInt()}%",
                      style: TextStyle(fontSize: 16)),
                ],
              ),
            );
          },
        );
      },
    );
  }

  void _showQualitySelection(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true, // Ensures the modal adjusts to content height
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(15),
          constraints: BoxConstraints(
            maxHeight: MediaQuery.of(context).size.height * 0.5, // Limits height
          ),
          child: SingleChildScrollView( // Prevents overflow
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("Select Video Quality",
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                ListTile(
                  title: Text("Auto"),
                  onTap: () {
                    Navigator.pop(context);
                    _controller.load(_controller.metadata.videoId);
                  },
                ),
                ListTile(
                  title: Text("720p HD"),
                  onTap: () {
                    Navigator.pop(context);
                    _controller.load(_controller.metadata.videoId,
                        startAt: _controller.value.position.inSeconds);
                  },
                ),
                ListTile(
                  title: Text("480p"),
                  onTap: () {
                    Navigator.pop(context);
                    _controller.load(_controller.metadata.videoId,
                        startAt: _controller.value.position.inSeconds);
                  },
                ),
                ListTile(
                  title: Text("360p"),
                  onTap: () {
                    Navigator.pop(context);
                    _controller.load(_controller.metadata.videoId,
                        startAt: _controller.value.position.inSeconds);
                  },
                ),
              ],
            ),
          ),
        );
      },
    );
  }

}


// class VideoPlayerScreen extends StatefulWidget {
//   String? url;
//   VideoPlayerScreen({this.url, super.key});
//
//   @override
//   State<VideoPlayerScreen> createState() => _VideoPlayerScreenState();
// }
//
// class _VideoPlayerScreenState extends State<VideoPlayerScreen> {
//   YoutubePlayerController? controller;
//   var height;
//   var width;
//   String? getYoutubeVideoId(String url) {
//     RegExp regExp = RegExp(
//       r"(?:(?:youtu\.be/|youtube\.com/(?:.*v(?:/|=)|(?:.*\/)?)([\w-]{11}))|([\w-]{11}))",
//       caseSensitive: false,
//       multiLine: false,
//     );
//
//     RegExpMatch? match = regExp.firstMatch(url);
//     return match?.group(1);
//   }
//   @override
//   void initState() {
//     print(widget.url);
//     print(getYoutubeVideoId(widget.url!));
//     controller = YoutubePlayerController(
//
//       initialVideoId: getYoutubeVideoId(widget.url!) ?? "",
//       flags: YoutubePlayerFlags(
//
//         autoPlay: true,
//         mute: true,
//         showLiveFullscreenButton: false,
//
//       ),
//
//     );
//
//     // TODO: implement initState
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     height = MediaQuery
//         .of(context)
//         .size
//         .height;
//     width = MediaQuery
//         .of(context)
//         .size
//         .width;
//     return Scaffold(
//       body: OrientationBuilder(
//         builder: (context, orientation) {
//           return SizedBox(
//             height: height,
//             width: width,
//             child: Stack(
//               children: <Widget>[
//                 controller == null
//                     ? const SizedBox()
//                     : GestureDetector(
//                   onLongPress: () {
//                     print("onLongPress");
//                   },
//                   child: SizedBox(
//                     height: height,
//                     width: width,
//                     child: YoutubePlayer(
//                       controller: controller!,
//                     ),
//                   ),
//                 ),
//                 Container(
//                   height: height / 3,
//                   width: width,
//                   color: Colors.transparent,
//                 ),
//                 Positioned(
//                   bottom: orientation == Orientation.portrait
//                       ? height * 0.07
//                       : height * 0.145,
//                   right: 10.0,
//                   child: Container(
//                     height: orientation == Orientation.portrait
//                         ? height * 0.05
//                         : height * 0.13,
//                     width: orientation == Orientation.portrait
//                         ? width * 0.68
//                         : width * 0.34,
//                     color: Colors.transparent,
//                   ),
//                 ),
//                 Positioned(
//                   right: 0,
//                   bottom: 0,
//                   child: InkWell(
//                     onTap: () {
//                       orientation == Orientation.portrait
//                           ? setPortedDown()
//                           : setPortedUp();
//                     },
//                     child: Container(
//                       height: 50,
//                       width: 90,
//                       decoration: BoxDecoration(
//                           color: Colors.green,
//                           borderRadius: BorderRadius.circular(10)),
//                       child: const Center(
//                         child: Icon(
//                           Icons.fullscreen,
//                           size: 40,
//                           color: Colors.white,
//                         ),
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           );
//         },
//       ),
//     );
//   }
//
//   @override
//   void dispose() async {
//     // setDataToClipboard();
//     SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual, overlays: SystemUiOverlay.values);  // to re-show bars
//
//     // FlutterStatusbarManager.setHidden(false);
//
//     await _getOrientation();
//     // controller.close();
//     super.dispose();
//   }
//   _getOrientation() async {
//     // Timer(Duration(seconds: 1), () {
//     SystemChrome.setEnabledSystemUIMode(SystemUiMode.manual,
//         overlays: SystemUiOverlay.values);
//
//     SystemChrome.setPreferredOrientations([
//       DeviceOrientation.landscapeRight,
//       DeviceOrientation.landscapeLeft,
//       DeviceOrientation.portraitUp,
//       DeviceOrientation.portraitDown,
//     ]);
//     // });
//   }
//
//   void setPortedDown() {
//     SystemChrome.setPreferredOrientations([
//       DeviceOrientation.landscapeRight,
//       DeviceOrientation.landscapeLeft,
//     ]);
//   }
//
//   void setPortedUp() {
//     SystemChrome.setPreferredOrientations([
//       DeviceOrientation.landscapeRight,
//       DeviceOrientation.landscapeLeft,
//       DeviceOrientation.portraitUp,
//       DeviceOrientation.portraitDown,
//     ]);
//   }
//
// }
