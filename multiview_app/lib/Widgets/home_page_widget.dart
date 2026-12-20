import 'youtube_player_widget.dart';
import 'package:material_ui/material_ui.dart';
import 'package:multiview_app/Widgets/login_widget.dart';
import 'multiview_webview_widget.dart';
class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title, required this.onAddCellReady});
  final String title;
  final void Function(Future<void> Function()) onAddCellReady;
  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  @override
  Widget build(BuildContext context) {
    // This method is rerun every time setState is called, for instance as done
    // by the _incrementCounter method above.
    //
    // The Flutter framework has been optimized to make rerunning build methods
    // fast, so that you can just rebuild anything that needs updating rather
    // than having to individually change instances of widgets.
    return
     Scaffold(
        body:SafeArea(top: true,
          child: Column(
            children: [ Container(decoration: BoxDecoration(border: Border.all(color: Colors.black, width: 2)),

                child: Row(mainAxisAlignment: MainAxisAlignment.center,children: [
                  IconButton(onPressed: (){Navigator.push(context,
                      MaterialPageRoute(builder: ((context) => LoginPage(onAddCellReady: widget.onAddCellReady))));},
                      icon: CircleAvatar(child: Icon(Icons.person),)),
                  Expanded(child: SingleChildScrollView(scrollDirection: Axis.horizontal, child: Row(
                    children: [
                      IconButton(onPressed: (){}, icon: CircleAvatar()),
                      IconButton(onPressed: (){}, icon: CircleAvatar()),
                      IconButton(onPressed: (){}, icon: CircleAvatar()),
                      IconButton(onPressed: (){}, icon: CircleAvatar()),
                      IconButton(onPressed: (){}, icon: CircleAvatar()),
                      IconButton(onPressed: (){}, icon: CircleAvatar()),
                      IconButton(onPressed: (){}, icon: CircleAvatar())],
                  ),))])),
              Expanded(
                child: Container(
                  width: double.infinity,
                  decoration: BoxDecoration(
                    border: Border.all(color: Colors.black, width: 2),
                  ),
                  child: MultiviewWebviewWidget(onReady: widget.onAddCellReady,),
                ),
              )
            ],
          ),
        )

    );
  }
}