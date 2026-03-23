import 'package:flutter/material.dart';
import "globals.dart";
import 'active.dart';

class AvailableAbilitiesPage extends StatefulWidget {
  const AvailableAbilitiesPage({super.key});

  @override
  State<AvailableAbilitiesPage> createState() => _AvailableAbilitiesPageState();
}

class _AvailableAbilitiesPageState extends State<AvailableAbilitiesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Available Abilities')),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Colors.white, Colors.green],
          ),
        ),
        child: Column(
          children: <Widget>[
            Text('Money: \$$money', style: const TextStyle(fontSize: 30)),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Navigate to Active Abilities page
                ElevatedButton(
                  onPressed: () {
                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(builder:(context) => ActiveAbilitiesPage(),)
                    // );
                    Navigator.pushNamed(context, '/active');
                  },
                  child: const Icon(Icons.list),
                ),
                // STEP 6: Back button - return to main game page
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
                itemCount: abilitiesList.length,
                itemBuilder: (context, index) {
                  return Card(
                    color: const Color(0xDDFFFFFF),
                    elevation: 4,
                    child: ListTile(
                      onTap: () async {
                        // Made async so we can use await
                        String message =
                            await Navigator.pushNamed(
                                  context,
                                  '/details',
                                  arguments: {
                                    'name': abilitiesList[index]['name'],
                                    'cost': abilitiesList[index]['cost'],
                                  },
                                )
                                as String; // Cast the returned value as String

                        // Show the message in a SnackBar
                        ScaffoldMessenger.of(
                          context,
                        ).showSnackBar(SnackBar(content: Text(message)));
                      }, // STEP 14: Navigate to Details page
                      title: Text(
                        "Name ${abilitiesList[index]['name']} ",
                      ), // STEP 13: Display ability name
                      subtitle: Text(
                        "Cost: ${abilitiesList[index]['cost']}",
                      ), // STEP 13: Display ability cost
                      trailing: ElevatedButton(
                        onPressed: abilitiesList[index]['cost'] > money
                            ? null // null disables the button (grays it out)
                            : () {
                                // Pull current item data
                                final currentItem = abilitiesList[index];
                                final int cost = currentItem['cost'];
                                final int value = currentItem['value'];

                                // Deduct money
                                money -= cost;

                                // Move from store to active list
                                activeAbilitiesList.add(currentItem);
                                abilitiesList.removeAt(index);

                                // Update modifier
                                if (currentItem['effect'] == '+') {
                                  countModifier += value;
                                } else {
                                  // multiply effect
                                  countModifier *= value;
                                }

                                // Update UI
                                setState(() {});
                              },
                        child: const Text("Buy"),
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
