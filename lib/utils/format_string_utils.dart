class FormatStringUtils {
  static Map<String, String> formatFullName(String? fullName) {
    List<String> nameParts = fullName!.split(" ");
    String lastName = nameParts.sublist(0, nameParts.length - 1).join(" ");
    String firstName = nameParts.last;

    return {'lastName': lastName, 'firstName': firstName};
  }

  static String parseVimeoUrlToID(String videoUrl) {
    if (videoUrl.isNotEmpty) {
      String path = videoUrl.split("/")[3];
      return path;
    }
    return "";
  }
}
