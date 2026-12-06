import 'package:libwithflutter/Providers/Lib_Provider.dart';
import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

class Home extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final text = TextEditingController();
    return Scaffold(
      appBar: AppBar(centerTitle: true, title: Text("data")),
      body: Consumer<LibProvider>(
        builder: (context, pravoider, child) {
          if (pravoider.libsmodel == null) {
            pravoider.Get();
            return CircularProgressIndicator();
          }
          return Column(
            children: [
              TextField(
                controller: text,
                onChanged: (value) async {
                  pravoider.GetSeearch(Titel: value);
                },
              ),
              Expanded(
                child: ListView.builder(
                  itemCount: pravoider.libsmodel!.libs.length,

                  itemBuilder: (context, index) {
                    final book = pravoider.libsmodel!.libs[index];
                    return ListTile(
                      // leading: Text(book.image),
                      title: Text(book.title),
                    );
                  },
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
