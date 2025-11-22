import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'recipe_model.dart'; 

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});





  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: RecipeListScreen(),
    );
  }
}

class RecipeListScreen extends StatefulWidget {

  @override
  State<RecipeListScreen> createState() => _RecipeListScreenState();
}

class _RecipeListScreenState extends State<RecipeListScreen> {

  Future<List<Recipe>> loadLocalJson() async {

    String jsonString = await rootBundle.loadString("assets/recipes.json");


    List<dynamic> data = jsonDecode(jsonString);


    return data.map((item) => Recipe.fromJson(item)).toList();
  }


  late Future<List<Recipe>> recipeFuture;

  @override
  void initState() {
    super.initState();
    recipeFuture = loadLocalJson();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Local JSON Recipes")),

      body: FutureBuilder<List<Recipe>>(
        future: recipeFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          }

          final recipes = snapshot.data!;

          return ListView.builder(
            itemCount: recipes.length,
            itemBuilder: (context, index) {
              final item = recipes[index];

              return Card(
                child: ListTile(
                  title: Text(item.title, style: TextStyle(fontWeight: FontWeight.bold),),
                  subtitle: Text(item.description, style: TextStyle(color:Colors.grey )),
                  trailing: Text("${item.calories} cal", style: TextStyle(color: Colors.red),),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
