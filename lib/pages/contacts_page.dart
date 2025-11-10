import 'package:flutter/material.dart';
import 'package:test_project/providers/user_provider.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';
import 'package:test_project/models/user_model.dart';
import 'package:test_project/widgets/custom_business_card.dart';
import 'detail_page_contact.dart';
import 'package:test_project/utils/message.dart';
import 'package:provider/provider.dart';


class ContactsPage extends StatelessWidget {
  final Function(String) onShowMessage;
  const ContactsPage({super.key, required this.onShowMessage});

  @override
  Widget build(BuildContext context) {
    final userProvider = context.watch<UserProvider>();

    void handleNavigation(User user) async{
    final result = await Navigator.push(
      context, 
      MaterialPageRoute(builder: (context) => DetailPage(user: user)),
    );
    if(result != null && result is Map){
      if(result['action'] == 'update' && result['user'] is User){
        userProvider.updateUser(result['user']);
      }else if(result['action'] == 'delete' && result['user'] is User){
        userProvider.deleteUser(result['user']);
        showStatusMessage("Contact delete successfully!");
      }
    }
  }

      return Column(children: [
        Padding(
          padding: const EdgeInsets.all(8.0),
          child: TypeAheadFormField<User>(
            textFieldConfiguration: const TextFieldConfiguration(
                decoration: InputDecoration(
                    hintText: 'Search Contact',
                    prefixIcon: Icon(Icons.search))),
            suggestionsCallback: (pattern) {
              return userProvider.searchUsers(pattern);
            },
            itemBuilder: (context, suggestion) {
              return ListTile(
                leading: const Icon(Icons.person),
                title: Text(suggestion.name),
              );
            },
            onSuggestionSelected: (suggestion) {
              Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => DetailPage(user: suggestion)))
                  .then((result) {
                if (result != null && result is Map) {
                  if (result['action'] == 'update' && result['user'] is User) {
                    userProvider.updateUser(result['user']);
                  } else if (result['action'] == 'delete' && result['user'] is User) {
                    userProvider.deleteUser(suggestion);
                  }
                }
              });
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const Text('Sort by: '),
              DropdownButton<SortOption>(
                value: userProvider.currentSortOption,
                items: const [
                  DropdownMenuItem(
                    value: SortOption.az,
                    child: Text("A \u2192 Z"),
                  ),
                  DropdownMenuItem(
                      value: SortOption.za, child: Text("Z \u2192 A")),
                  DropdownMenuItem(
                      value: SortOption.recentlyAdded,
                      child: Text("Recently Added")),
                  DropdownMenuItem(
                      value: SortOption.recentlyUpdated,
                      child: Text("Recently Updated"))
                ],
                onChanged: (SortOption? newValue) {
                  if (newValue != null) {
                    context.read<UserProvider>().sortUsers(newValue);
                  }
                },
              )
            ],
          ),
        ),
        const Divider(),
        Expanded(
            child: userProvider.allUsers.isEmpty
                ? const Center(
                    child: Text(
                      "No contact yet. \nTap '+' to add new contact",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 18, color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    itemCount: userProvider.allUsers.length,
                    itemBuilder: (context, index) {
                      final user = userProvider.allUsers[index];
                      return Dismissible(
                        key: ValueKey(user.id),
                        confirmDismiss: (direction) async{
                          return await showDialog(
                            context: context, 
                            builder: (BuildContext context){
                              return AlertDialog(
                                title: const Text('Confirm delete'),
                                content: Text("Are you sure want to delete ${user.name}?"),
                                actions: <Widget>[
                                  TextButton(
                                  onPressed:() => Navigator.of(context).pop(false), 
                                  child: const Text('Cancel'),
                                  ),
                                  TextButton(
                                    onPressed: () => Navigator.of(context).pop(true), 
                                    child: const Text("Delete"),
                                    ),
                                ],
                              );
                            },
                            );
                        }, 
                        onDismissed: (direction){
                          userProvider.deleteUser(user);
                          onShowMessage("${user.name} deleted successfully!");
                        },
                        background: Container(
                          color: Colors.red.shade700,
                          alignment: Alignment.centerRight,
                          padding: const EdgeInsets.only(right:20.0),
                          child: const Icon(Icons.delete, color: Colors.white,),
                        ),
                        direction: DismissDirection.endToStart,
                        child: InkWell(
                          onTap: () => handleNavigation(user),
                          child: BusinessCard(user: user),
                        )
                        );
                    },
                  ))
      ]);
  }
}