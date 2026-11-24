class Todolistmodel {
  bool Status;
  String Massage;
  List<dynamic> list;
  Todolistmodel({required this.Massage, required this.Status, required this.list});
  factory Todolistmodel.fromJson(Map<String, dynamic> Json) {
    return Todolistmodel(Massage: Json['message'], Status: Json['status'], list: Json['todoList']);
  }
}
