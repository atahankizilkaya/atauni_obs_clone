import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';
import 'package:obs/sayfalar/giris_ekrani.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
with TickerProviderStateMixin {

  AnimationController? _controller;
  var sayac=0;

  @override
  void initState() {
    super.initState();
    _controller=AnimationController(
      duration: const Duration(seconds: 3),
      vsync: this,
      reverseDuration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Lottie.asset(
        'assets/obs_lottie1.json',
        controller: _controller,
        height: MediaQuery.of(context).size.height*1,
        animate: true,
        repeat: true,
        reverse: true,
        onLoaded: (yapi){
          _controller!
            ..duration=yapi.duration
            ..forward(from: 0).whenComplete(() =>
                  Navigator.pushReplacement(context,
                      MaterialPageRoute(builder: (context) => const GirisEkrani())));
        },
      ),
    );
  }
}
