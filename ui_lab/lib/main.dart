import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // 이 위젯은 애플리케이션의 최상위 위젯입니다.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // 애플리케이션의 테마를 설정합니다.
        //
        // 직접 해보기: "flutter run"으로 앱을 실행해 보세요. 보라색 툴바가
        // 표시됩니다. 앱을 종료하지 않은 상태에서 아래 colorScheme의
        // seedColor를 Colors.green으로 바꾼 뒤 "hot reload"를 실행해 보세요.
        // 변경 사항을 저장하거나 Flutter를 지원하는 IDE의 hot reload 버튼을
        // 누르거나, 명령줄에서 앱을 실행했다면 "r" 키를 누르면 됩니다.
        //
        // 카운터가 0으로 초기화되지 않는 점을 확인할 수 있습니다. reload 중에도
        // 애플리케이션 상태는 유지됩니다. 상태까지 초기화하려면 hot restart를
        // 사용하세요.
        //
        // 이 방식은 값뿐 아니라 코드 변경에도 적용됩니다. 대부분의 코드 변경은
        // hot reload만으로 바로 확인할 수 있습니다.
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  // 이 위젯은 애플리케이션의 홈 페이지입니다. 상태를 가지는 StatefulWidget이며,
  // 아래에 정의된 State 객체가 화면에 영향을 주는 값을 관리합니다.

  // 이 클래스는 State에 전달되는 설정 값을 담습니다. 여기서는 부모 위젯인 App이
  // 전달한 title 값을 보관하고, State의 build 메서드에서 사용합니다.
  // Widget 하위 클래스의 필드는 항상 "final"로 선언합니다.

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int _counter = 0;

  void _incrementCounter() {
    setState(() {
      // setState를 호출하면 Flutter 프레임워크에 이 State가 변경되었다고 알리고,
      // 그 결과 아래 build 메서드가 다시 실행되어 화면에 변경된 값이 반영됩니다.
      // setState 없이 _counter만 바꾸면 build가 다시 호출되지 않아 화면에는
      // 아무 변화가 없는 것처럼 보입니다.
      _counter++;
    });
  }

  @override
  Widget build(BuildContext context) {
    // 이 메서드는 위의 _incrementCounter처럼 setState가 호출될 때마다 다시 실행됩니다.
    //
    // Flutter 프레임워크는 build 메서드를 빠르게 다시 실행할 수 있도록
    // 최적화되어 있어서, 필요한 부분을 다시 빌드하는 방식으로 화면을 갱신할 수
    // 있습니다.
    return Scaffold(
      appBar: AppBar(
        // 직접 해보기: 이 색상을 Colors.amber 같은 특정 색으로 바꾼 뒤
        // hot reload를 실행해 보세요. 다른 색상은 그대로 두고 AppBar 색만
        // 바뀌는 것을 확인할 수 있습니다.
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        // App.build 메서드에서 생성한 MyHomePage 객체의 값을 가져와
        // appBar 제목으로 사용합니다.
        title: Text(widget.title),
      ),
      body: Center(
        // Center는 하나의 child를 받아 부모의 가운데에 배치하는 레이아웃 위젯입니다.
        child: Column(
          // Column도 레이아웃 위젯이며, 여러 child를 세로 방향으로 배치합니다.
          // 기본적으로 가로로는 child 크기에 맞추고, 세로로는 부모 높이를 최대한
          // 채우려고 동작합니다.
          //
          // Column에는 자신의 크기와 child 배치를 제어하는 여러 속성이 있습니다.
          // 여기서는 mainAxisAlignment를 사용해 child들을 세로 방향 기준으로
          // 가운데 정렬합니다. Column의 주 축은 세로축이고, 교차 축은 가로축입니다.
          //
          // 직접 해보기: "debug painting"을 켜 보세요. IDE의
          // "Toggle Debug Paint" 기능을 사용하거나 콘솔에서 "p"를 누르면
          // 각 위젯의 와이어프레임을 볼 수 있습니다.
          mainAxisAlignment: .center,
          children: [
            const Text('You have pushed the button this many times:'),
            Text(
              '$_counter',
              style: Theme.of(context).textTheme.headlineMedium,
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _incrementCounter,
        tooltip: 'Increment',
        child: const Icon(Icons.add),
      ),
    );
  }
}
