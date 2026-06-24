import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../app_state.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final appState = Provider.of<AppStateManager>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Settings"),
        backgroundColor: Colors.teal,
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          SwitchListTile(
            title: const Text("Dark Mode"),
            value: appState.themeMode == ThemeMode.dark,
            onChanged: (val) {
              appState.toggleTheme();
            },
          ),
          ListTile(
            title: const Text("Currency"),
            trailing: DropdownButton<String>(
              value: appState.currency,
              onChanged: (val) {
                if (val != null) {
                  appState.changeCurrency(val);
                }
              },
              items: const [
                DropdownMenuItem(value: '\$', child: Text("USD")),
                DropdownMenuItem(value: '₨', child: Text("PKR")),
              ],
            ),
          ),
          const Divider(height: 30),
          ElevatedButton.icon(
            icon: const Icon(Icons.logout),
            label: const Text("Logout"),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              appState.setUserName(null);
              Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false);
            },
          ),
          const SizedBox(height: 10),
          ElevatedButton.icon(
            icon: const Icon(Icons.delete_forever),
            label: const Text("Reset All Data"),
            style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
            onPressed: () {
              _showResetConfirmationDialog(context, appState);
            },
          ),
        ],
      ),
    );
  }

  void _showResetConfirmationDialog(
      BuildContext context, AppStateManager appState) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text("Confirm Reset"),
        content: const Text(
            "Are you sure you want to delete all transactions and reset your balance and budget?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              appState.resetAllData();
              Navigator.pop(ctx);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text("Data has been reset.")),
              );
            },
            child: const Text("Confirm"),
          ),
        ],
      ),
    );
  }
}
