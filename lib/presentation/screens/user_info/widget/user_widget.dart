import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class UserWidget extends StatelessWidget {
  const UserWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Hive.box("gym");
    final keys = user.keys.cast<String>().toList();
    final withoutName = keys.where((item) => item != "name").toList();

    return SafeArea(
        child: Container(
      color: Colors.black,
      child: Column(
        children: [
          // Center(
          //   child: Image.network(
          //     "/assets/images/download.gif",
          //     height: 200,
          //     width: 200,
          //     fit: BoxFit.cover,
          //   ),
          // ),

          SizedBox(
            height: 50,
          ),
          Expanded(
            child: ListView.builder(
                itemCount: withoutName.length,
                itemBuilder: (context, index) {
                  final key = withoutName[index];
                  final value = user.get(key);
                  return Container(
                    child: Row(
                      children: [
                        SizedBox(
                          height: 50,
                        ),
                        Flexible(
                          flex: 45,
                          child: Container(
                            // color: Colors.yellow,
                            width: MediaQuery.of(context).size.width * 0.5,

                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Container(
                                  // color: Colors.blue,
                                  width:
                                      MediaQuery.of(context).size.width * 0.35,
                                  child: Text(
                                    keys[index],
                                    style: TextStyle(
                                        fontSize: 18,
                                        color: Colors.white,
                                        decoration: TextDecoration.none),
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                        // Divider(height: 100,),
                        Container(
                          width: 1,
                          height: 60, // or double.infinity for full height
                          color: Colors.grey,
                          margin: const EdgeInsets.symmetric(horizontal: 8),
                        ),
                        Flexible(
                          flex: 45,
                          child: Container(
                            // color: Colors.green,
                            width: MediaQuery.of(context).size.width * 0.5,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Container(
                                    // color: Colors.deepPurple,
                                    width: MediaQuery.of(context).size.width *
                                        0.35,
                                    child: value is List
                                        ? Container(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children:
                                                  value.map<Widget>((item) {
                                                return Text(item,
                                                    style: TextStyle(
                                                        color: Colors.white,
                                                        fontSize: 18,
                                                        decoration:
                                                            TextDecoration
                                                                .none));
                                              }).toList(),
                                            ),
                                          )
                                        : value is Map && value.isNotEmpty
                                            ? Text(value['title'],
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 18,
                                                    decoration:
                                                        TextDecoration.none))
                                            : Text(
                                                value.toString(),
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    fontSize: 18,
                                                    decoration:
                                                        TextDecoration.none),
                                              )),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                }),
          ),
        ],
      ),
    ));
  }
}
