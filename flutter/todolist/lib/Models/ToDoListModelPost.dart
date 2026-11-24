class Todolistmodelpost {
   bool Status;
  String Massage;
  Todolistmodelpost({required this.Massage, required this.Status});
  factory Todolistmodelpost.fromJson(Map<String, dynamic> Json) {
    return Todolistmodelpost(Massage: Json['message'], Status: Json['status']);
  }
}