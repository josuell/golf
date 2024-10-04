extension GroupListExtension<T> on List<T> {
  Map<K, List<T>> groupBy<K>(K Function(T) keyFunction) {
    return this.fold<Map<K, List<T>>>({}, (Map<K, List<T>> map, T element) {
      final key = keyFunction(element);
      if (!map.containsKey(key)) {
        map[key] = [];
      }
      map[key]!.add(element);
      return map;
    });
  }
}
