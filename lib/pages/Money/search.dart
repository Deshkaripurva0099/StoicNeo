import 'package:flutter/material.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as Map;

    final query = args["query"];
    final actions = args["actions"];
    final accounts = args["accounts"];
    final transactions = args["transactions"];

    final actionResults = actions.where((item) =>
        item["label"].toString().toLowerCase().contains(query.toLowerCase()));

    final accountResults = accounts.where((item) =>
        item["title"].toString().toLowerCase().contains(query.toLowerCase()));

    final txResults = transactions.where((item) =>
        item["label"].toString().toLowerCase().contains(query.toLowerCase()));

    return Scaffold(
      appBar: AppBar(
        title: Text("Search: $query"),
      ),
      body: ListView(
        padding: EdgeInsets.all(16),
        children: [
          Text("Actions", style: TextStyle(fontWeight: FontWeight.bold)),
          ...actionResults
              .map((e) => ListTile(
                    leading: Icon(e["icon"]),
                    title: Text(e["label"]),
                  ))
              .toList(),
          SizedBox(height: 20),
          Text("Accounts", style: TextStyle(fontWeight: FontWeight.bold)),
          ...accountResults
              .map((e) => ListTile(
                    title: Text(e["title"]),
                    subtitle: Text(e["number"]),
                  ))
              .toList(),
          SizedBox(height: 20),
          Text("Transactions", style: TextStyle(fontWeight: FontWeight.bold)),
          ...txResults
              .map((e) => ListTile(
                    leading: Icon(e["icon"], color: e["color"]),
                    title: Text(e["label"]),
                    subtitle: Text(e["date"]),
                    trailing: Text(e["amount"]),
                  ))
              .toList(),
        ],
      ),
    );
  }
}
