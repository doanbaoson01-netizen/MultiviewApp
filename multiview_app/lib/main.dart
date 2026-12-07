import 'package:material_ui/material_ui.dart';
import 'package:multiview_app/Widgets/login_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: .fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(title: 'Flutter Demo Home Page'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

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
    return Scaffold(
      body:SafeArea(top: true,
        child: Column(
          children: [ Container(decoration: BoxDecoration(border: Border.all(color: Colors.black, width: 2)),

              child: Row(mainAxisAlignment: MainAxisAlignment.center,children: [
                IconButton(onPressed: (){Navigator.push(context,
                    MaterialPageRoute(builder: ((context) => const LoginPage())));},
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
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    // Each section takes at least half the viewport height,
                    // but grows dynamically if its content is taller.
                    final minSectionHeight = (constraints.maxHeight - 2) / 2;

                    return SingleChildScrollView(
                      scrollDirection: Axis.vertical,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          ConstrainedBox(
                            constraints: BoxConstraints(minHeight: minSectionHeight),
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Text('Multiview Row 1'),
                                  // Add any dynamic or variable-height widgets here
                                ],
                              ),
                            ),
                          ),
                          const Divider(color: Colors.black, thickness: 2, height: 2),
                          ConstrainedBox(
                            constraints: BoxConstraints(minHeight: minSectionHeight),
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Text('Multiview Row 2'),
                                  // Add any dynamic or variable-height widgets here
                                ],
                              ),
                            ),
                          ),
                          const Divider(color: Colors.black, thickness: 2, height: 2),
                          ConstrainedBox(
                            constraints: BoxConstraints(minHeight: minSectionHeight),
                            child: Padding(
                              padding: const EdgeInsets.all(16.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Text('Multiview Row 3'),
                                  // Add any dynamic or variable-height widgets here
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            )
          ],
        ),
      )

    );
  }
}


