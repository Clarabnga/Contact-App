import 'package:flutter/material.dart';
import 'package:test_project/models/user_model.dart';
import 'package:test_project/models/call_log_model.dart';
import 'package:test_project/providers/user_provider.dart';
import 'add_edit_user_page.dart';
import 'package:provider/provider.dart';
import 'package:test_project/utils/message.dart';

class DetailPage extends StatefulWidget {
  final User user;
  const DetailPage({super.key, required this.user});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  late User _currentUser;

  @override
  void initState() {
    super.initState();
    _currentUser = widget.user;
  }

  void _navigateAndEditUser(BuildContext context) async {
    final editedUser = await Navigator.push(
        context,
        MaterialPageRoute(
            builder: (context) => AddEditUserPage(user: _currentUser)));

    if (editedUser != null && editedUser is User) {
      setState(() {
        Navigator.pop(context, {
          'action': 'update',
          'user': editedUser,
        });
        showStatusMessage('Update contact successfully!');
      });
    }
  }

  void _confirmDelete(BuildContext context) {
    showDialog(
        context: context,
        builder: (context) {
          return AlertDialog(
            title: const Text("Delete contact"),
            content: Text("are u sure want to delete ${_currentUser.name}?"),
            actions: <Widget>[
              TextButton(
                child: const Text('cancel'),
                onPressed: () {
                  Navigator.of(context).pop();
                },
              ),
              TextButton(
                  child: const Text("delete"),
                  onPressed: () {
                    Navigator.of(context).pop();
                    Navigator.of(context)
                        .pop({'action': 'delete', 'user': _currentUser});
                  })
            ],
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    String formatBirthday(DateTime? birthday) {
      if (birthday == null) {
        return 'Not set';
      }
      return '${birthday.day}/${birthday.month}/${birthday.year}';
    }

    return WillPopScope(
        onWillPop: () async {
          Navigator.pop(context, {'action': 'update', 'user': _currentUser});
          return true;
        },
        child: Scaffold(
          appBar: AppBar(
            actions: [
              IconButton(
                  icon: Icon(Icons.add_call),
                  onPressed: () {
                    final userProvider = context.read<UserProvider>();
                    userProvider.addCallLog(_currentUser, CallType.missed);
                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
                      content: Text('calling ${_currentUser.name}..'),
                      duration: const Duration(seconds: 2),
                    ));
                  }),
              PopupMenuButton<String>(
                onSelected: (value) {
                  if (value == 'edit') {
                    _navigateAndEditUser(context);
                  } else if (value == 'delete') {
                    _confirmDelete(context);
                  }
                },
                itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
                  const PopupMenuItem(value: 'edit', child: Text('Edit')),
                  const PopupMenuItem(value: 'delete', child: Text('Delete'))
                ],
              )
            ],
          ),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: ListView(
              children: [
                Center(
                  child: Column(
                    children: [
                CircleAvatar(
                 radius: 70,
                 backgroundImage: NetworkImage(_currentUser.avatarUrl),
                 onBackgroundImageError: (exception, stackTrace){},
                 child: const Icon(Icons.person),
                ),
                const SizedBox(height: 16),
                Text(_currentUser.name,
                    style: const TextStyle(
                        fontSize: 24.0, fontWeight: FontWeight.bold)),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                DataTable(columns: const <DataColumn>[
                  DataColumn(label: Text('')),
                  DataColumn(label: Text('')),
                ], rows: <DataRow>[
                  DataRow(cells: <DataCell>[
                    const DataCell(Icon(Icons.person_outline)),
                    DataCell(Text(_currentUser.username)),
                  ]),
                  DataRow(cells: <DataCell>[
                    const DataCell(Icon(Icons.phone_outlined)),
                    DataCell(Text(_currentUser.phone))
                  ]),
                  DataRow(cells: <DataCell>[
                    const DataCell(Icon(Icons.email_outlined)),
                    DataCell(Text(_currentUser.email))
                  ]),
                  DataRow(cells: <DataCell>[
                    const DataCell(Icon(Icons.group_outlined)),
                    DataCell(Text(_currentUser.role))
                  ]),
                  DataRow(cells: <DataCell>[
                    const DataCell(Icon(Icons.cake_outlined)),
                    DataCell(Text(formatBirthday(_currentUser.birthday)))
                  ])
                ])
              ],
            ),
          ),
        ));
  }
}
