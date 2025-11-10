import 'package:flutter/material.dart';
import 'package:test_project/providers/user_provider.dart';
import 'package:provider/provider.dart';
import 'package:test_project/models/call_log_model.dart';

class RecentsPage extends StatelessWidget {
  const RecentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final userProvider = context.watch<UserProvider>();

    return userProvider.callHistory.isEmpty
        ? const Center(
            child: Text("No recent calls",
                style: TextStyle(fontSize: 18, color: Colors.grey)),
          )
        : ListView.builder(
            itemCount: userProvider.callHistory.length,
            itemBuilder: (context, index) {
              final call = userProvider.callHistory[index];
              IconData getCallIcon(CallType type) {
                switch (type) {
                  case CallType.incoming:
                    return Icons.call_received;
                  case CallType.outgoing:
                    return Icons.call_made;
                  case CallType.missed:
                    return Icons.call_missed;
                }
              }

              return ListTile(
                leading: Icon(getCallIcon(call.callType)),
                title: Text(call.contactName),
                subtitle: Text(
                  '${call.callTime.toLocal()}'.split(' ')[0],
                ),
                trailing: Text(
                    '${call.callTime.hour}:${call.callTime.minute.toString().padLeft(2, '0')}'),
              );
            });
  }
}
