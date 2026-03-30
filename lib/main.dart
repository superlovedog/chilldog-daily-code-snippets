import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '🐾 奈奈寶貝的黑色字體不晃碼錶 🐾',
      debugShowCheckedModeBanner: false,
      home: const SteadyStopwatch(),
    );
  }
}

class SteadyStopwatch extends StatefulWidget {
  const SteadyStopwatch({super.key});

  @override
  State<SteadyStopwatch> createState() => _SteadyStopwatchState();
}

class _SteadyStopwatchState extends State<SteadyStopwatch> {
  final Stopwatch _stopwatch = Stopwatch();
  Timer? _timer;
  bool _isRunning = false;

  void _toggle() {
    setState(() {
      if (_isRunning) {
        // 🛑 奈奈寶貝幫你按下暫停囉！
        _stopwatch.stop();
        _timer?.cancel();
        _isRunning = false;
      } else {
        // ▶️ 碼錶開始衝刺啦！
        _stopwatch.start();
        _isRunning = true;
        // 每 10 毫秒更新一次畫面，跟小狗寶貝的 Python 版本一樣唷！
        _timer = Timer.periodic(const Duration(milliseconds: 10), (timer) {
          setState(() {});
        });
      }
    });
  }

  void _reset() {
    setState(() {
      // 🔄 全部歸零，重新出發！
      _stopwatch.stop();
      _stopwatch.reset();
      _timer?.cancel();
      _isRunning = false;
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  // 把數字裝進不會晃動的漂亮小盒子裡 🎁
  Widget _buildDigitBox(String digit) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 2),
      width: 32, // 固定寬度，保證絕對不晃動！
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(4),
      ),
      child: Text(
        digit,
        style: const TextStyle(
          fontFamily: 'Consolas', // 專屬的等寬字體！
          fontSize: 42,
          fontWeight: FontWeight.bold,
          color: Colors.black, // 帥氣的純黑色字體！
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // 🧮 奈奈寶貝來幫忙算時間囉！
    int microseconds = _stopwatch.elapsedMicroseconds;
    int seconds = microseconds ~/ 1000000;
    // 因為 Flutter 的 Stopwatch 最高只有到微秒，我們偷偷乘 1000 變成奈秒的格式 🤫
    int fraction = (microseconds % 1000000) * 1000; 

    // 把它變成字串，前面不夠的補上 0 唷！
    String secStr = seconds.toString().padLeft(3, '0');
    String fracStr = fraction.toString().padLeft(9, '0');
    String fullStr = secStr + fracStr; // 總共 12 位數！

    return Scaffold(
      backgroundColor: const Color(0xFFECF0F1), // 小狗寶貝喜歡的明亮淺灰色！
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 標題區塊
            const Text(
              "💎 SOLID BLACK TEXT TIMER 💎",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2C3E50),
              ),
            ),
            const SizedBox(height: 30),
            
            // 數字顯示區塊 🔢
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 整數部分 (3位)
                for (int i = 0; i < 3; i++) _buildDigitBox(fullStr[i]),
                
                // 可愛的小數點
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4),
                  child: Text(
                    ".",
                    style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold, color: Colors.black),
                  ),
                ),
                
                // 小數部分 (9位)
                for (int i = 3; i < 12; i++) _buildDigitBox(fullStr[i]),
              ],
            ),
            const SizedBox(height: 40),
            
            // 按鈕區塊 🕹️
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // 啟動/暫停按鈕
                ElevatedButton.icon(
                  onPressed: _toggle,
                  icon: Icon(_isRunning ? Icons.stop : Icons.play_arrow, color: Colors.white),
                  label: Text(
                    _isRunning ? "🛑 STOP" : "▶️ START",
                    style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _isRunning ? const Color(0xFFD35400) : const Color(0xFF27AE60),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
                const SizedBox(width: 20),
                
                // 歸零按鈕
                ElevatedButton.icon(
                  onPressed: _reset,
                  icon: const Icon(Icons.refresh, color: Colors.white),
                  label: const Text(
                    "🔄 RESET",
                    style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFC0392B),
                    padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                    elevation: 0,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 30),
            
            // 底部資訊區塊
            const Text(
              "Hardware Precision: Flutter Stopwatch (Microseconds simulated to ns)",
              style: TextStyle(fontSize: 12, color: Color(0xFF7F8C8D)),
            )
          ],
        ),
      ),
    );
  }
}