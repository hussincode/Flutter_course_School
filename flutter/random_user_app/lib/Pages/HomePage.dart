import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:random_user_app/Pages/Profile.dart';
import 'package:random_user_app/Providers/Provider.dart';

class Homepage extends StatefulWidget {
  const new({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("Random Users")),

      body: Consumer<UsersProvider>(
        builder: (context, Provider, child) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Provider.isloading
                    ? CircularProgressIndicator()
                    : Provider.usersmodel == null
                    ? Text("Relaod The Page")
                    : Expanded(
                        child: ListView.builder(
                          itemCount: Provider.usersmodel!.results.length,
                          itemBuilder: (context, index) {
                            final user = Provider.usersmodel!.results[index];
                            final FirstName = user["name"]["first"];
                            final SecondName = user["name"]["last"];
                            final Email = user["email"];
                            final ImageURL = user["picture"]["thumbnail"];

                            return Card(
                              margin: EdgeInsets.symmetric(vertical: 6),
                              child: ListTile(
                                leading: CircleAvatar(
                                  backgroundImage: NetworkImage(ImageURL),
                                ),
                                title: Text("$FirstName $SecondName"),
                                subtitle: Text("$Email"),
                                onTap: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) =>  Profile(user: user,),
                                    ),
                                  );
                                },
                              ),
                            );
                          },
                        ),
                      ),
              ],
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.read<UsersProvider>().getUser();
        },
        child: Icon(Icons.download),
      ),
    );
  }
}
