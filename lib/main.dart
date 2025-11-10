import 'package:flutter/material.dart';
import 'pages/add_edit_user_page.dart';
import 'models/user_model.dart';
import 'providers/user_provider.dart';
import 'package:provider/provider.dart';
import 'utils/message.dart';
import 'pages/contacts_page.dart';
import 'pages/recent_calls_page.dart';

final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>(); // -> 


void main() {
  //wrap the app with changenotifierprovider => make userprovider available to all widget
  runApp(ChangeNotifierProvider(
    create: (context) => UserProvider(), //create instances of our brain
    child: const MyApp(),
  ));
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: navigatorKey,
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.grey[900],
            elevation: 0, // Text color in the AppBar
          ),
          inputDecorationTheme: InputDecorationTheme(
              //style for text field
              filled: true,
              fillColor: Colors.grey[800],
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                  borderSide: BorderSide.none))),
      title: 'Flutter Demo',
      home: const MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int selectedIndex = 0; //track the currently selected tabs
  final List<String> pageTitles = ['Contacts', 'Recent Calls'];
  final List<Widget> pages = [
    ContactsPage(onShowMessage: showStatusMessage),
    RecentsPage(),
  ];

  
   @override
  Widget build(BuildContext context) {    
    final userProvider = context.read<UserProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Center(
          child: Text(pageTitles[selectedIndex]),
        ),
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.grey[900],
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Contacts'),
          BottomNavigationBarItem(icon: Icon(Icons.call), label: 'Recents'),
        ],
        currentIndex: selectedIndex,
        onTap: (index) =>  setState(() => selectedIndex = index),
      ),
      floatingActionButton: selectedIndex == 0 ? FloatingActionButton(
        onPressed: () async {
          final newUser = await Navigator.push(
            context, 
            MaterialPageRoute(builder: (context) => const AddEditUserPage())
            );
            if(newUser != null && newUser is User){
              userProvider.addUser(newUser);
              showStatusMessage("Contact Added successfully!");
            }
        },
        child: const Icon(Icons.add),
        ) 
     : null
    );
    }
}









