import 'package:flutter/material.dart';
import "globals.dart";
import "available.dart";

class ActiveAbilitiesPage extends StatefulWidget {
  const ActiveAbilitiesPage({super.key});

  @override
  State<ActiveAbilitiesPage> createState() => _ActiveAbilitiesPageState();
}

class _ActiveAbilitiesPageState extends State<ActiveAbilitiesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Active Abilities')),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.white, Colors.yellow],
          ),
        ),
        child: Column(
          children: [
            Text('Money: \$$money', style: const TextStyle(fontSize: 30)),
            Text(
              "Modifier: $countModifier",
              style: const TextStyle(fontSize: 30),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Navigate to Store (Available Abilities) page
                ElevatedButton(
                  onPressed: () {
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(builder:(context) => AvailableAbilitiesPage())
                    // );
                    Navigator.pushNamed(context, '/available');
                  },
                  child: const Icon(Icons.store),
                ),
                // STEP 7: Back button - return to main game page
                ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  child: Text("Back"),
                ),
              ],
            ),
            Expanded(
              child: ListView.builder(
                itemCount: activeAbilitiesList.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: const Color(0xDDFFFFFF),
                    elevation: 4,
                    child: ListTile(
                      title: Text(activeAbilitiesList[index]["name"]),
                      subtitle: Text(
                        "Cost: ${activeAbilitiesList[index]["cost"]}",
                      ),
                      trailing: ElevatedButton(
                        onPressed: () {
                          // Pull current item data
                          final currentItem = activeAbilitiesList[index];
                          final int value = currentItem['value'];
                          final int cost = currentItem['cost'];

                          // Move from active back to available
                          abilitiesList.add(currentItem);
                          activeAbilitiesList.remove(currentItem);

                          // Refund money
                          money += cost;

                          // Reverse the modifier effect
                          switch (currentItem['effect']) {
                            case '+':
                              countModifier -= value;
                              break;
                            case '×':
                              countModifier =
                                  countModifier ~/
                                  value; // ~/ is integer division
                              break;
                          }

                          // Update UI
                          setState(() {});
                        },
                        child: const Text("Remove"),
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
