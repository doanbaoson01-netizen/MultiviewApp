import 'package:material_ui/material_ui.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key, required this.onLogout});
  final VoidCallback onLogout;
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
            onPressed: onLogout,
            icon: Icon(Icons.logout_outlined),
            label: Text('Logout'),
            style: OutlinedButton.styleFrom(foregroundColor: Colors.red, side: BorderSide(color: Colors.red)),))
    ]),
    ); 
  }
}