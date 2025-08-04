import 'package:drawer/screen_two.dart';
import 'package:flutter/material.dart';

class homescreen extends StatefulWidget {
  static const String id = 'homescreen';
  const homescreen({super.key});

  @override
  State<homescreen> createState() => _homescreenState();
}

class _homescreenState extends State<homescreen> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text(
            'Screen 1',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.deepPurple,
        ),
        drawer: SafeArea(
          child: Drawer(
            child: SafeArea(
                child: ListView(
                  padding: EdgeInsets.zero,
                            children:  [
                const UserAccountsDrawerHeader(
                    accountName: Text('Kathrine Smith'),
                    currentAccountPicture: CircleAvatar(
                      backgroundImage: NetworkImage('https://images.pexels.com/photos/415829/pexels-photo-415829.jpeg'),
                    ),
                    accountEmail: Text('kathrine@gmail.com')),
                              const ListTile(
                                leading: Icon(Icons.home),
                                title: Text('Home'),
                              ),
                              ListTile(
                                leading: Icon(Icons.ac_unit),
                                onTap: (){
                                  Navigator.pushNamed(context, screentwo.id);
                                },
                                title: Text('Page 1'),
                              ),
                              const ListTile(
                                leading: Icon(Icons.logout),
                                title: Text('Logout'),
                              ),
                            ],
                          )),
            
          ),
          
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            TextButton(
              onPressed: () {
                Navigator.pushNamed(context, screentwo.id);
                // Navigator.push(context,
                //     MaterialPageRoute(builder: (context) => screentwo()));
              },
              child: Center(child: Text('Screen 1')),
            ),
          ],
        ),
      ),
    );
  }
}
