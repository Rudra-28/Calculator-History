import 'dart:io';

import 'package:apps/helper.dart';
import 'package:apps/main.dart';
import 'package:apps/provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:provider/provider.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Calculator")),
      body: Consumer<MathProvider>(
        builder: (context, provider, child) => Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.blue,
                  ),
                  height: 60,
                  width: 300,
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextField(
                      controller: provider.num1,
                      decoration: InputDecoration(
                        labelText: "Enter first number",
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 20),
                Container(
                  height: 60,
                  width: 300,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    color: Colors.blue,
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: TextField(
                      controller: provider.num2,
                      decoration: InputDecoration(
                        labelText: "Enter second number",
                        iconColor: Colors.black54,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(minimumSize: Size(100, 100)),
                  onPressed: () {
                    provider.add();
                    print(provider.result);
                  },
                  child: Text("Add"),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(minimumSize: Size(100, 100)),
                  onPressed: () {
                    provider.sub();
                    print(provider.result);
                  },
                  child: Text("Subtract"),
                ),
              ],
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  style: ElevatedButton.styleFrom(minimumSize: Size(100, 100)),
                  onPressed: () {
                    if (provider.num2 == 0) {
                      Showmsg(context, "Invalid Operation");
                    }
                    provider.div();
                    print(provider.result);
                  },
                  child: Text("Divide"),
                ),
                SizedBox(width: 10),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(minimumSize: Size(100, 100)),
                  onPressed: () {
                    provider.mul();
                    print(provider.result);
                  },
                  child: Text("Multiply"),
                ),
              ],
            ),
            SizedBox(height: 10),
            Container(
              height: 200,
              width: 400,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                color: Colors.deepPurple[300],
              ),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(13.0),
                        child: Text("History", style: TextStyle(fontSize: 20)),

                      ),
                    ],
                  ),
              Expanded(
                   child: ListView.builder(itemCount: provider.historyList.length,
                   itemBuilder:(context, index){
                    final item = provider.historyList[index];
                    return Padding(
                      padding: const EdgeInsets.fromLTRB(10, 5, 10, 5),
                      child: Text("${item.num1}${item.operator}${item.num2} =  ${item.result}"),
                    );
                   } ,),
                 )
                 ,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
