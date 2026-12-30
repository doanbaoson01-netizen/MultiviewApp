import 'package:material_ui/material_ui.dart';
import 'package:multiview_app/Database%20models/user.dart';
import 'package:multiview_app/Database models/user.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key, required this.onLogout, required this.currentUser});
  final VoidCallback onLogout;
  final User currentUser;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
      ),
      body: ListView(children: [
      Center(
        child: Column(children: [
          IconButton(onPressed: () {}, icon: CircleAvatar(radius: 50, child: Icon(Icons.person, size: 35,)) ),
          Text(currentUser.Username!, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),),
          Text(currentUser.Email, style: TextStyle(fontSize: 14),),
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
          title: Title(color: Colors.black ,child: Text('Account Information')),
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
            onPressed: () { showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  title: Text('Confirm Logout'), 
                  content: Text("Are you sure you want to Logout of this account?"),
                  actions: [
                    TextButton(onPressed: () {Navigator.pop(context); onLogout();} , child: Text('Okay')),
                    TextButton(onPressed: () => Navigator.pop(context), child: Text('Cancel'),)
                  ],);
              });},
            icon: Icon(Icons.logout_outlined),
            label: Text('Logout'),
            style: OutlinedButton.styleFrom(foregroundColor: Colors.red, side: BorderSide(color: Colors.red)),))
    ]),
    ); 
  }
}