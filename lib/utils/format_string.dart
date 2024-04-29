Map<String, String> formatFullName(String? fullName){
  List<String> nameParts = fullName!.split(" ");
  String lastName = nameParts.sublist(0, nameParts.length - 1).join(" ");
  String firstName = nameParts.last;

  return {
    'lastName' : lastName,
    'firstName' : firstName
  };
}