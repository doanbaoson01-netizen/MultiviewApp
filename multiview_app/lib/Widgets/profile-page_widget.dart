import 'package:material_ui/material_ui.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  String selectedOption = 'Option 1';

  @override
  Widget build(BuildContext context) {
    return ListView(children: [
      Center(
        child: Column(children: [
        IconButton(onPressed: () {}, icon: CircleAvatar(radius: 50, child: Icon(Icons.person, size: 35,)) ),
        Text('Username', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),),
        Text('email_holder@email.com', style: TextStyle(fontSize: 14),),
        OutlinedButton(onPressed: () {}, child: Text('Edit Profile'))
        ],),
    
      ),
      SizedBox(height: 32), //For spacing purpose
      Padding(padding: EdgeInsets.symmetric(horizontal: 16), 
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Account', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24)),
        
      ],)
      ),
      Padding(padding: EdgeInsets.symmetric(horizontal: 0), child: Column(children: [
        ListTile(
          leading: Icon(Icons.person), 
          title: Title(color: Colors.black ,child: Text('Acccount Information')),
          trailing: Icon(Icons.chevron_right), onTap: () {},),
        ListTile(
          leading: Icon(Icons.favorite_border),
          title: Row(children: [Text('Favorite Channels'), Spacer(), Text('67 channels', style: TextStyle(fontSize: 12) )],),
          trailing: Icon(Icons.chevron_right),
          onTap: () {},
        )
      ],)
      ),
      SizedBox(height: 48,),
      Padding(padding: EdgeInsets.symmetric(horizontal: 16),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text('Preferences', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 24),)
      ],)),
      Padding(padding: EdgeInsets.symmetric(horizontal: 0), child: Column(children: [
        ListTile(
          leading: Icon(Icons.settings),
          title: Text('App Settings'),
          trailing: Icon(Icons.chevron_right),
          onTap: () {},
        ),
        ListTile(
          leading: Icon(Icons.notifications_none_outlined),
          title: Text('Notifications'),
          trailing: Icon(Icons.chevron_right),
          onTap: () {},
        )
      ],),),
      SizedBox(height: 100),
      SizedBox(width: double.infinity, height: 50, 
        child: OutlinedButton.icon(
          onPressed: () {showDialog(context: context, builder: (context) {
            return AlertDialog(
              title: Text('Logout'),
              content: Text('You sure you want to logout, cuh?'),
              actions: [
                TextButton(onPressed: () => Navigator.pop(context), child: Text('Yuh')),
                TextButton(onPressed: () => Navigator.pop(context), child: Text('Nuh uh'))
              ],
              // in-class example
              // title: Text('Hello'),
              // content: Column(children: [
              //   TextField(),
              //   RadioListTile(title: Text('Option 1'), value: 'Option 1', groupValue: selectedOption, onChanged: (value) {
              //     setState(() {
              //       selectedOption = value!;
              //     });
              //   },),
              //   RadioListTile(title: Text('Option 2'), value: 'Option 2', groupValue: selectedOption, onChanged: (value) {
              //     setState(() {
              //       selectedOption = value!;
              //     });
              //   } ,)
              // ],), 
              // actions: [
              //   TextButton(onPressed: () => Navigator.pop(context), child: Text('Save')),
              //   TextButton(onPressed: () => Navigator.pop(context), child: Text('Close'))
              // ],
            );
          });}, 
          icon: Icon(Icons.logout_outlined),
          label: Text('Logout'),
          style: OutlinedButton.styleFrom(foregroundColor: Colors.red, side: BorderSide(color: Colors.red)),))
    ]);
  }
}