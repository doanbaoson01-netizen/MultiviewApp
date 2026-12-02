import 'package:material_ui/material_ui.dart';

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
      body: Center(
        child: Column( 
          children: [ Container(decoration: BoxDecoration(border: Border.all(color: Colors.black, width: 2)),
            
            child:  Row(children: [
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
            Container(height: 800, decoration: BoxDecoration(border: Border.all(color: Colors.black, width: 2)),
            child: Column(children: [
              Expanded(child: Row (mainAxisAlignment: MainAxisAlignment.center, children: [Text('Multiview Row 1')])),
              Divider(color: Colors.black, thickness: 2, height: 2,),
              Expanded(child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Text('Multiview Row 2')]))
            ],))
            
        ],
        ),
      ),
    );
  }
}

class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Login'),

      ),
      body: Stack(
        children: [
          Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(width: 300, child: TextField(
          decoration: InputDecoration(labelText: 'Username', border: OutlineInputBorder()),),),

        SizedBox(height: 16,),

        SizedBox(width: 300, child: TextField(
          decoration: InputDecoration(labelText: 'Password', border: OutlineInputBorder()),),),

        SizedBox(height: 16,),
        ElevatedButton(onPressed: () {}, child: Text('Login'))
      ],),),
      Positioned(top: 100, left: 0, right: 0, child: Center(
        child: Container(width: 150, height: 150, decoration: BoxDecoration(border: Border.all(color: Colors.black, width: 2)),),
      ),)
      ]
      
      ),
    );
  }    
}
