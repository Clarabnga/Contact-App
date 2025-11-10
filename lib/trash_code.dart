// This is a StatefulWidget. It's split into two classes.
// The first class (LikeCounter) is the public, unchanging part.

// class LikeCounter extends StatefulWidget{
// const LikeCounter({super.key});
// // The magic happens here. This method creates the mutable "State" object
// // that will hold our data and manage the widget's lifecycle.
//   @override
//   State<LikeCounter> createState() => _LikeCounterState();
// }

// The second class (_LikeCounterState) is the private, "State" object.
// WHY IT'S STATEFUL:
// - It has internal, private variables to hold its data (_likeCount, _isLiked).
// - It has a method (_toggleLike) that can CHANGE that data.
// - When the data changes inside setState(), it tells Flutter to REBUILD
//   the widget to reflect the new state. It's a "smart" widget.
// class _LikeCounterState extends State<LikeCounter>{
//   //internal state(memory)
//   int _likeCount = 999;
//   bool _isLiked = false;

//   //logic to update the like count
//   void _toggleLike(){
//     // setState is a special Flutter method. It does two things:
//     // 1. It runs the code inside its curly braces {}.
//     // 2. It then tells Flutter that this widget's state has changed and it
//     //    needs to be rebuilt to show the updated values.
//     setState(() {
//       if(_isLiked){
//         _likeCount -= 1;
//         _isLiked = false;
//       }else{
//         _likeCount += 1;
//         _isLiked = true;
//       }
//     });
//   }
//   @override
//   Widget build (BuildContext context){
    
//     return ElevatedButton(
//       onPressed: _toggleLike,
//       style: ElevatedButton.styleFrom(
//         primary: _isLiked ? Colors.red : Colors.grey,
//         padding:  const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12.0),
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Icon(
//             _isLiked ? Icons.favorite : Icons.favorite_border,
//             color: Colors.white,
//           ),
//           const SizedBox(width: 8.0),
//           Text(
//             '$_likeCount likes',
//             style: const TextStyle(fontSize: 18.0, color: Colors.white),
//           )
//         ],
//       ),
//     );
//   }

// }
// Widget build(BuildContext context){
  //    // Scaffold is a pre-designed layout for a typical material design screen.
  //   // It gives us an app bar, a body, floating action buttons, etc.
  //   return Scaffold(
  //     appBar: AppBar(
  //       title: const Text('Stateless widget vs Stateful widget'),
  //     ),
  //     body: Center(
  //       child:Column(
  //         // mainAxisAlignment.center tells the Column to align its children
  //         // in the vertical center of the screen.
  //         mainAxisAlignment: MainAxisAlignment.center,
  //         children: <Widget> [
  //           const BusinnessCard( //stateless widget
  //             name: 'Clara Bunga',
  //             title: 'Digital Information Technology',
  //           ),
  //           //sized box is used to add space between widgets.
  //           const SizedBox(height: 40),
  //           const LikeCounter(), //stateful widget, no need data cuz it manages its own state
  //         ],
  //       ),
  //       ),
  //   );
  // }

  //@override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Contact List'),
//       ),
//       body: _buildBody(),
//       floatingActionButton: FloatingActionButton(
//         onPressed: _navigateAndAddUser,
//         child: const Icon(Icons.add),
//       )
//     );
//   }
// }

  // final TextEditingController _searchController = TextEditingController();
  // @override
  // void initState() {
  //   super.initState();
  //   final userProvider = Provider.of<UserProvider>(context, listen: false);

  //   _searchController.addListener(() {
  //     userProvider.filterUsers(_searchController.text);
  //   });
  // }

  // controller: _searchController,

  // Future<void> _makePhoneCall(BuildContext context, String phoneNumber) async{
  //   final userProvider = context.read<UserProvider>();
  //   final Uri launcUri = Uri(
  //     scheme: 'tel',
  //     path: phoneNumber
  //   );
  //   userProvider.addCallLog(_currentUser, CallType.missed);
    
  //   if(await canLaunchUrl(launcUri)){
  //     await launchUrl(launcUri);
  //   }else{
  //     ScaffoldMessenger.of(context).showSnackBar(
  //       SnackBar(
  //         content: Text('could not launch dialer for $phoneNumber'
  //         )        )
  //     );
  //   }
  // }
